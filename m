From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/59] cadvisor test: move to module
Date: Wed, 31 Aug 2016 05:13:56 +0000
Message-ID: <18142.patch.03425d4b6d51@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/03425d4b6d516eac6eafb58e22f689b36601e2d7
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/cadvisor.nix  |  4 +++
 .../services/monitoring/tests/cadvisor.nix    | 35 +++++++++++++++++++
 nixos/release.nix                             |  5 +--
 nixos/tests/cadvisor.nix                      | 35 -------------------
 4 files changed, 42 insertions(+), 37 deletions(-)
 create mode 100644 nixos/modules/services/monitoring/tests/cadvisor.nix
 delete mode 100644 nixos/tests/cadvisor.nix

diff --git a/nixos/modules/services/monitoring/cadvisor.nix b/nixos/modules/services/monitoring/cadvisor.nix
index 8ae8b12056ce..e75656693a2f 100644
--- a/nixos/modules/services/monitoring/cadvisor.nix
+++ b/nixos/modules/services/monitoring/cadvisor.nix
@@ -96,4 +96,8 @@ in {
 
     virtualisation.docker.enable = mkDefault true;
   };
+
+  meta.tests = {
+    cadvisor = ./tests/cadvisor.nix;
+  };
 }
diff --git a/nixos/modules/services/monitoring/tests/cadvisor.nix b/nixos/modules/services/monitoring/tests/cadvisor.nix
new file mode 100644
index 000000000000..e9d0c182861b
--- /dev/null
+++ b/nixos/modules/services/monitoring/tests/cadvisor.nix
@@ -0,0 +1,35 @@
+{ pkgs, ... } : {
+  name = "cadvisor";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ offline ];
+  };
+
+  nodes = {
+    machine = { config, pkgs, ... }: {
+      services.cadvisor.enable = true;
+    };
+
+    influxdb = { config, pkgs, lib, ... }: with lib; {
+      services.cadvisor.enable = true;
+      services.cadvisor.storageDriver = "influxdb";
+      services.influxdb.enable = true;
+    };
+  };
+
+  testScript =
+    ''
+      startAll;
+      $machine->waitForUnit("cadvisor.service");
+      $machine->succeed("curl http://localhost:8080/containers/");
+
+      $influxdb->waitForUnit("influxdb.service");
+
+      # create influxdb database
+      $influxdb->succeed(q~
+        curl -XPOST http://localhost:8086/query --data-urlencode "q=CREATE DATABASE root"
+      ~);
+
+      $influxdb->waitForUnit("cadvisor.service");
+      $influxdb->succeed("curl http://localhost:8080/containers/");
+    '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 42b190ded671..be37b144c49d 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -257,7 +257,6 @@ in rec {
   tests.blivet = callTest tests/blivet.nix {};
   tests.boot = callSubTests tests/boot.nix {};
   tests.boot-stage1 = callTest tests/boot-stage1.nix {};
-  tests.cadvisor = hydraJob (import tests/cadvisor.nix { system = "x86_64-linux"; });
   tests.chromium = (callSubTests tests/chromium.nix { system = "x86_64-linux"; }).stable;
   tests.cjdns = callTest tests/cjdns.nix {};
   tests.containers-ipv4 = callTest tests/containers-ipv4.nix {};
@@ -331,7 +330,9 @@ in rec {
   tests.udisks2 = callTest tests/udisks2.nix {};
   tests.virtualbox = callSubTests tests/virtualbox.nix { system = "x86_64-linux"; };
   tests.xfce = callTest tests/xfce.nix {};
-  tests.module = moduleTests {};
+  tests.module = moduleTests {
+    cadvisor = { systems = [ "x86_64-linux" ]; };
+  };
 
 
   /* Build a bunch of typical closures so that Hydra can keep track of
diff --git a/nixos/tests/cadvisor.nix b/nixos/tests/cadvisor.nix
deleted file mode 100644
index f0083ab18e45..000000000000
--- a/nixos/tests/cadvisor.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-import ./make-test.nix ({ pkgs, ... } : {
-  name = "cadvisor";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ offline ];
-  };
-
-  nodes = {
-    machine = { config, pkgs, ... }: {
-      services.cadvisor.enable = true;
-    };
-
-    influxdb = { config, pkgs, lib, ... }: with lib; {
-      services.cadvisor.enable = true;
-      services.cadvisor.storageDriver = "influxdb";
-      services.influxdb.enable = true;
-    };
-  };
-
-  testScript =
-    ''
-      startAll;
-      $machine->waitForUnit("cadvisor.service");
-      $machine->succeed("curl http://localhost:8080/containers/");
-
-      $influxdb->waitForUnit("influxdb.service");
-
-      # create influxdb database
-      $influxdb->succeed(q~
-        curl -XPOST http://localhost:8086/query --data-urlencode "q=CREATE DATABASE root"
-      ~);
-
-      $influxdb->waitForUnit("cadvisor.service");
-      $influxdb->succeed("curl http://localhost:8080/containers/");
-    '';
-})
