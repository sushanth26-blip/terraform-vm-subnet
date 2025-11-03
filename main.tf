provider "google" {
  project     = "organic-storm-476711-i1"
  credentials = file("E:/stdymtrls/stdygcpkey/compute-terraform.json")
  region      = "asia-south1"
}


    resource "google_compute_network" "vpc_network"{ 
  project                 = "organic-storm-476711-i1"
  name                    = "vpc-test-network"
  auto_create_subnetworks = false
  mtu                     = 1460
}
resource "google_compute_subnetwork" "subnet-1" {
  name          = "test-sush-subnet1"
  ip_cidr_range = "10.2.0.0/16"
  region        = "asia-south1"
  network       = google_compute_network.vpc_network.id
}
resource "google_service_account" "compute_engine_service_account" {
  account_id   = "compute-engine-acc-26"
  display_name = "Compute_engine_serv_acc"
}
#creating vm with storage and network

resource "google_compute_instance" "compute-engine" {
  name         = "test-engine"
  machine_type = "n2-standard-2"
  zone         = "asia-south1-c"

  tags = ["foo", "bar"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
      labels = {
        my_label = "value"
      }
    }
  }
  
  network_interface {
    network = google_compute_network.vpc_network.id
    subnetwork = google_compute_subnetwork.subnet-1.id 

    access_config {
      // Ephemeral public IP
    }
  }


  service_account {
    # Google recommends custom service accounts that have cloud-platform scope and permissions granted via IAM Roles.
    email  = google_service_account.compute_engine_service_account.email
    scopes = ["cloud-platform"]
  }
}
# data "google_client_config" "current"{}

# output "project"{
#   value= data.google_client_config.current.project
# }