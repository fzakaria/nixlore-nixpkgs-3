From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/59] samba test: move to module
Date: Wed, 31 Aug 2016 05:14:51 +0000
Message-ID: <18142.patch.bbd357be34dc@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/bbd357be34dcb771fcf212b07f04956aa3147cb6
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/samba.nix    |  4 ++
 .../network-filesystems/tests/samba.nix       | 48 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/samba.nix                         | 48 -------------------
 4 files changed, 52 insertions(+), 49 deletions(-)
 create mode 100644 nixos/modules/services/network-filesystems/tests/samba.nix
 delete mode 100644 nixos/tests/samba.nix

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 7de85b59e2af..cc7f044b541a 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -223,4 +223,8 @@ in
       })
     ];
 
+  meta.tests = {
+    samba = ./tests/samba.nix;
+  };
+
 }
diff --git a/nixos/modules/services/network-filesystems/tests/samba.nix b/nixos/modules/services/network-filesystems/tests/samba.nix
new file mode 100644
index 000000000000..3f09924c5bcf
--- /dev/null
+++ b/nixos/modules/services/network-filesystems/tests/samba.nix
@@ -0,0 +1,48 @@
+{ pkgs, ... }:
+
+{
+  name = "samba";
+
+  meta.maintainers = [ pkgs.lib.maintainers.eelco ];
+
+  nodes =
+    { client =
+        { config, pkgs, ... }:
+        { fileSystems = pkgs.lib.mkVMOverride
+            { "/public" = {
+                fsType = "cifs";
+                device = "//server/public";
+                options = [ "guest" ];
+              };
+            };
+        };
+
+      server =
+        { config, pkgs, ... }:
+        { services.samba.enable = true;
+          services.samba.shares.public =
+            { path = "/public";
+              "read only" = true;
+              browseable = "yes";
+              "guest ok" = "yes";
+              comment = "Public samba share.";
+            };
+          networking.firewall.allowedTCPPorts = [ 139 445 ];
+          networking.firewall.allowedUDPPorts = [ 137 138 ];
+        };
+    };
+
+  # client# [    4.542997] mount[777]: sh: systemd-ask-password: command not found
+
+  testScript =
+    ''
+      $server->start;
+      $server->waitForUnit("samba-smbd");
+      $server->waitForUnit("samba-nmbd");
+      $server->succeed("mkdir -p /public; echo bar > /public/foo");
+
+      $client->start;
+      $client->waitForUnit("network.target");
+      $client->succeed("[[ \$(cat /public/foo) = bar ]]");
+    '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 3f928c626538..1d0c5bb15c7e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -257,7 +257,6 @@ in rec {
   tests.proxy = callTest tests/proxy.nix {};
   tests.quake3 = callTest tests/quake3.nix {};
   tests.runInMachine = callTest tests/run-in-machine.nix {};
-  tests.samba = callTest tests/samba.nix {};
   tests.simple = callTest tests/simple.nix {};
   tests.module = moduleTests {
     cadvisor = { systems = [ "x86_64-linux" ]; };
diff --git a/nixos/tests/samba.nix b/nixos/tests/samba.nix
deleted file mode 100644
index d6658ef0400b..000000000000
--- a/nixos/tests/samba.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-import ./make-test.nix ({ pkgs, ... }:
-
-{
-  name = "samba";
-
-  meta.maintainers = [ pkgs.lib.maintainers.eelco ];
-
-  nodes =
-    { client =
-        { config, pkgs, ... }:
-        { fileSystems = pkgs.lib.mkVMOverride
-            { "/public" = {
-                fsType = "cifs";
-                device = "//server/public";
-                options = [ "guest" ];
-              };
-            };
-        };
-
-      server =
-        { config, pkgs, ... }:
-        { services.samba.enable = true;
-          services.samba.shares.public =
-            { path = "/public";
-              "read only" = true;
-              browseable = "yes";
-              "guest ok" = "yes";
-              comment = "Public samba share.";
-            };
-          networking.firewall.allowedTCPPorts = [ 139 445 ];
-          networking.firewall.allowedUDPPorts = [ 137 138 ];
-        };
-    };
-
-  # client# [    4.542997] mount[777]: sh: systemd-ask-password: command not found
-
-  testScript =
-    ''
-      $server->start;
-      $server->waitForUnit("samba-smbd");
-      $server->waitForUnit("samba-nmbd");
-      $server->succeed("mkdir -p /public; echo bar > /public/foo");
-
-      $client->start;
-      $client->waitForUnit("network.target");
-      $client->succeed("[[ \$(cat /public/foo) = bar ]]");
-    '';
-})
