From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/59] panamax test: move to module
Date: Wed, 31 Aug 2016 05:14:25 +0000
Message-ID: <18142.patch.68440fb3c558@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/68440fb3c558565a229e6ce7706bbea9052afe1b
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/panamax.nix    |  4 ++++
 .../services/cluster/tests/panamax.nix        | 21 +++++++++++++++++++
 nixos/release.nix                             |  2 +-
 nixos/tests/panamax.nix                       | 21 -------------------
 4 files changed, 26 insertions(+), 22 deletions(-)
 create mode 100644 nixos/modules/services/cluster/tests/panamax.nix
 delete mode 100644 nixos/tests/panamax.nix

diff --git a/nixos/modules/services/cluster/panamax.nix b/nixos/modules/services/cluster/panamax.nix
index b47ff744fc27..360c2283f3a5 100644
--- a/nixos/modules/services/cluster/panamax.nix
+++ b/nixos/modules/services/cluster/panamax.nix
@@ -153,4 +153,8 @@ in {
     environment.systemPackages = [ panamax_api panamax_ui ];
     users.extraGroups.panamax.gid = config.ids.gids.panamax;
   };
+
+  meta.tests = {
+    panamax = ./tests/panamax.nix;
+  };
 }
diff --git a/nixos/modules/services/cluster/tests/panamax.nix b/nixos/modules/services/cluster/tests/panamax.nix
new file mode 100644
index 000000000000..5783970a0d5d
--- /dev/null
+++ b/nixos/modules/services/cluster/tests/panamax.nix
@@ -0,0 +1,21 @@
+{ pkgs, ...} : {
+  name = "panamax";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ offline ];
+  };
+
+  machine = { config, pkgs, ... }: {
+    services.panamax.enable = true;
+  };
+
+  testScript =
+    ''
+      startAll;
+      $machine->waitForUnit("panamax-api.service");
+      $machine->waitForUnit("panamax-ui.service");
+      $machine->waitForOpenPort(3000);
+      $machine->waitForOpenPort(8888);
+      $machine->succeed("curl --fail http://localhost:8888/ > /dev/null");
+      $machine->shutdown;
+    '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 3b0a6d885b93..6a9a16a7e4c1 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -287,7 +287,6 @@ in rec {
   tests.nfs3 = callTest tests/nfs.nix { version = 3; };
   tests.nfs4 = callTest tests/nfs.nix { version = 4; };
   tests.nsd = callTest tests/nsd.nix {};
-  #tests.panamax = hydraJob (import tests/panamax.nix { system = "x86_64-linux"; });
   tests.printing = callTest tests/printing.nix {};
   tests.proxy = callTest tests/proxy.nix {};
   tests.quagga = callTest tests/quagga.nix {};
@@ -302,6 +301,7 @@ in rec {
     docker = { systems = [ "x86_64-linux" ]; };
     etcd = { systems = [ "x86_64-linux" ]; };
     fleet = { systems = [ "x86_64-linux" ]; };
+    panamax = { systems = [ "x86_64-linux" ]; };
   };
 
   /* Build a bunch of typical closures so that Hydra can keep track of
diff --git a/nixos/tests/panamax.nix b/nixos/tests/panamax.nix
deleted file mode 100644
index 088aa79f8c61..000000000000
--- a/nixos/tests/panamax.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "panamax";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ offline ];
-  };
-
-  machine = { config, pkgs, ... }: {
-    services.panamax.enable = true;
-  };
-
-  testScript =
-    ''
-      startAll;
-      $machine->waitForUnit("panamax-api.service");
-      $machine->waitForUnit("panamax-ui.service");
-      $machine->waitForOpenPort(3000);
-      $machine->waitForOpenPort(8888);
-      $machine->succeed("curl --fail http://localhost:8888/ > /dev/null");
-      $machine->shutdown;
-    '';
-})
