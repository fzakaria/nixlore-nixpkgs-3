From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] glances service: Add package injection
Date: Tue, 28 Feb 2017 10:57:00 +0000
Message-ID: <23266.patch.995955c810fc@nixpkgs.nixlore.dev>
In-Reply-To: <23266@nixpkgs.nixlore.dev>
References: <23266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23266/commits/995955c810fcdb11c27f1d4a4310f3b94888359d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/glances.nix | 34 ++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/glances.nix b/nixos/modules/services/monitoring/glances.nix
index 7638a95a7245..72241d260ffb 100644
--- a/nixos/modules/services/monitoring/glances.nix
+++ b/nixos/modules/services/monitoring/glances.nix
@@ -28,6 +28,38 @@ let
         else cfg.conf;
     };
 
+  mkPkgDep = cfg: pkg: if cfg then pkg else null;
+
+  pyPkgs = pkgs.pythonPackages;
+
+  package = pkgs.glances.overrideAttrs (attrs: {
+    # attrs.withBatinfoPkg
+    attrs.withBernhardPkg = mkPkgDep cfg.export-riemann pyPkgs.bernhard;
+    # attrs.withBottlePkg
+    attrs.withCassandra-driverPkg = mkPkgDep cfg.export-cassandra pyPkgs.cassandra-driver;
+    attrs.withCouchdbPkg = mkPkgDep cfg.export-couchdb pyPkgs.couchdb;
+    attrs.withDockerPkg = mkPkgDep !cfg.disable-docker pyPkgs.docker;
+    attrs.withElasticsearchPkg = mkPkgDep cfg.export-elasticsearch pyPkgs.elasicsearch;
+    attrs.withHddtempPkg = mkPkgDep !cfg.disable-hddtemp pyPkgs.hddtemp;
+    attrs.withInfluxdbPkg = mkPkgDep cfg.export-influxdb pyPkgs.influxdb;
+    attrs.withMatplotlibPkg = mkPkgDep cfg.enable-history pyPkgs.matplotlib;
+    # attrs.withNetifacesPkg
+    # attrs.withNvidia-ml-pyPkg
+    # attrs.withPikaPkg
+    attrs.withPotsdbPkg = mkPkgDep cfg.export-opentsdb pyPkgs.potsdb;
+    attrs.withPy3sensorsPkg = mkPkgDep !cfg.disable-left-sidebar pyPkgs.py3sensors;
+    attrs.withPy-cpuinfoPkg = mkPkgDep !cfg.disable-quicklook pyPkgs.py-cpuinfo;
+    attrs.withPymdstatPkg = mkPkgDep !cfg.disable-raid pyPkgs.pymdstat;
+    # attrs.withPysnmpPkg
+    # attrs.withPystachePkg
+    # attrs.withPyzmqPkg
+    # attrs.withRequestsPkg
+    # attrs.withScandirPkg
+    attrs.withStatsdPkg = mkPkgDep cfg.export-statsd pyPkgs.statsd;
+    # attrs.withWifiPkg
+    attrs.withZeroconfPkg = mkPkgDep cfg.export-zeromq pyPkgs.zmq;
+  });
+
   # Building the commandline flags for glances here
   glancesCommands = ""
     + "--config ${mkConfig cfg}"
@@ -472,7 +504,7 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = [ pkgs.pythonPackages.glances ];
+    environment.systemPackages = [ package ];
 
     systemd.services.glances = {
       description = "Glances monitoring service";
