From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] prometheus-*: trivial cleanup
Date: Sat, 29 Aug 2015 21:51:58 +0000
Message-ID: <9539.patch.ff03cf23c667@nixpkgs.nixlore.dev>
In-Reply-To: <9539@nixpkgs.nixlore.dev>
References: <9539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9539/commits/ff03cf23c667d0656380613bb8e56486bff13f18
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/alertmanager/default.nix   | 4 ++--
 .../monitoring/prometheus/collectd_exporter/default.nix       | 2 +-
 pkgs/servers/monitoring/prometheus/default.nix                | 2 +-
 .../monitoring/prometheus/haproxy_exporter/default.nix        | 2 +-
 pkgs/servers/monitoring/prometheus/mesos_exporter/default.nix | 2 +-
 pkgs/servers/monitoring/prometheus/node_exporter/default.nix  | 2 +-
 pkgs/servers/monitoring/prometheus/pushgateway/default.nix    | 2 +-
 pkgs/servers/monitoring/prometheus/statsd_bridge/default.nix  | 2 +-
 8 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/alertmanager/default.nix b/pkgs/servers/monitoring/prometheus/alertmanager/default.nix
index 91b4bb9e9f95..36867f17da34 100644
--- a/pkgs/servers/monitoring/prometheus/alertmanager/default.nix
+++ b/pkgs/servers/monitoring/prometheus/alertmanager/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, goPackages, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
 let self = goPackages.buildGoPackage rec {
   name = "prometheus-alertmanager-${rev}";
@@ -31,7 +31,7 @@ let self = goPackages.buildGoPackage rec {
 
   meta = with lib; {
     description = "Alert dispatcher for the Prometheus monitoring system";
-    homepage = "https://github.com/prometheus/alertmanager";
+    homepage = https://github.com/prometheus/alertmanager;
     license = licenses.asl20;
     maintainers = with maintainers; [ benley ];
     platforms = platforms.unix;
diff --git a/pkgs/servers/monitoring/prometheus/collectd_exporter/default.nix b/pkgs/servers/monitoring/prometheus/collectd_exporter/default.nix
index dff02d3cc921..d652347fdab0 100644
--- a/pkgs/servers/monitoring/prometheus/collectd_exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/collectd_exporter/default.nix
@@ -16,7 +16,7 @@ let self = goPackages.buildGoPackage rec {
 
   meta = with lib; {
     description = "Relay server for exporting metrics from collectd to Prometheus";
-    homepage = "https://github.com/prometheus/alertmanager";
+    homepage = https://github.com/prometheus/alertmanager;
     license = licenses.asl20;
     maintainers = with maintainers; [ benley ];
     platforms = platforms.unix;
diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index bdf87e279ba3..86399363fe24 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, goPackages, fetchFromGitHub, vim }:
+{ lib, goPackages, fetchFromGitHub }:
 
 let self = goPackages.buildGoPackage rec {
   name = "prometheus-${version}";
diff --git a/pkgs/servers/monitoring/prometheus/haproxy_exporter/default.nix b/pkgs/servers/monitoring/prometheus/haproxy_exporter/default.nix
index 9ff421aa212f..8ea0677d163f 100644
--- a/pkgs/servers/monitoring/prometheus/haproxy_exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/haproxy_exporter/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, goPackages, fetchFromGitHub, }:
+{ lib, goPackages, fetchFromGitHub }:
 
 let self = goPackages.buildGoPackage rec {
   name = "prometheus-haproxy-exporter-0.4.0";
diff --git a/pkgs/servers/monitoring/prometheus/mesos_exporter/default.nix b/pkgs/servers/monitoring/prometheus/mesos_exporter/default.nix
index 1fd9224e17ff..d9b78bcc0b9f 100644
--- a/pkgs/servers/monitoring/prometheus/mesos_exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/mesos_exporter/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, goPackages, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
 let self = goPackages.buildGoPackage rec {
   name = "prometheus-mesos-exporter-${rev}";
diff --git a/pkgs/servers/monitoring/prometheus/node_exporter/default.nix b/pkgs/servers/monitoring/prometheus/node_exporter/default.nix
index 8635228a612c..2aff12a42a4b 100644
--- a/pkgs/servers/monitoring/prometheus/node_exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/node_exporter/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, goPackages, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
 with goPackages;
 
diff --git a/pkgs/servers/monitoring/prometheus/pushgateway/default.nix b/pkgs/servers/monitoring/prometheus/pushgateway/default.nix
index 5d21b53ab722..ee6d071a84ca 100644
--- a/pkgs/servers/monitoring/prometheus/pushgateway/default.nix
+++ b/pkgs/servers/monitoring/prometheus/pushgateway/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, goPackages, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
 with goPackages;
 
diff --git a/pkgs/servers/monitoring/prometheus/statsd_bridge/default.nix b/pkgs/servers/monitoring/prometheus/statsd_bridge/default.nix
index 52672edcdb61..f4dea0b7580c 100644
--- a/pkgs/servers/monitoring/prometheus/statsd_bridge/default.nix
+++ b/pkgs/servers/monitoring/prometheus/statsd_bridge/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, goPackages, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
 let self = goPackages.buildGoPackage rec {
   name = "prometheus-statsd-bridge-${version}";
