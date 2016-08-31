From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/59] gocd-server test: move to module
Date: Wed, 31 Aug 2016 05:14:00 +0000
Message-ID: <18142.patch.67699e036f0c@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/67699e036f0cd7a26caa10605c84b068965ae1e0
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gocd-server/default.nix                   |  4 +++
 .../gocd-server/test.nix                      | 28 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/gocd-server.nix                   | 28 -------------------
 4 files changed, 32 insertions(+), 29 deletions(-)
 create mode 100644 nixos/modules/services/continuous-integration/gocd-server/test.nix
 delete mode 100644 nixos/tests/gocd-server.nix

diff --git a/nixos/modules/services/continuous-integration/gocd-server/default.nix b/nixos/modules/services/continuous-integration/gocd-server/default.nix
index 4bb792055d25..61bc09f14afb 100644
--- a/nixos/modules/services/continuous-integration/gocd-server/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-server/default.nix
@@ -190,4 +190,8 @@ in {
       };
     };
   };
+
+  meta.tests = {
+    gocd-server = ./test.nix;
+  };
 }
diff --git a/nixos/modules/services/continuous-integration/gocd-server/test.nix b/nixos/modules/services/continuous-integration/gocd-server/test.nix
new file mode 100644
index 000000000000..10b680aa4bfd
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/gocd-server/test.nix
@@ -0,0 +1,28 @@
+# verifies:
+#   1. GoCD server starts
+#   2. GoCD server responds
+
+{ pkgs, ...} :
+
+{
+  name = "gocd-server";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ swarren83 ];
+  };
+
+nodes = {
+  gocd_server =
+    { config, pkgs, ... }:
+    {
+      virtualisation.memorySize = 2046;
+      services.gocd-server.enable = true;
+    };
+};
+
+  testScript = ''
+    $gocd_server->start;
+    $gocd_server->waitForUnit("gocd-server");
+    $gocd_server->waitForOpenPort("8153");
+    $gocd_server->waitUntilSucceeds("curl -s -f localhost:8153/go");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 27caecf91e0e..b2dfcd828647 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -269,7 +269,6 @@ in rec {
   tests.firewall = callTest tests/firewall.nix {};
   tests.fleet = hydraJob (import tests/fleet.nix { system = "x86_64-linux"; });
   #tests.gitlab = callTest tests/gitlab.nix {};
-  tests.gocd-server = callTest tests/gocd-server.nix {};
   tests.gnome3 = callTest tests/gnome3.nix {};
   tests.gnome3-gdm = callTest tests/gnome3-gdm.nix {};
   tests.grsecurity = callTest tests/grsecurity.nix {};
diff --git a/nixos/tests/gocd-server.nix b/nixos/tests/gocd-server.nix
deleted file mode 100644
index b473d4ad61c7..000000000000
--- a/nixos/tests/gocd-server.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-# verifies:
-#   1. GoCD server starts
-#   2. GoCD server responds
-
-import ./make-test.nix ({ pkgs, ...} :
-
-{
-  name = "gocd-server";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ swarren83 ];
-  };
-
-nodes = {
-  gocd_server =
-    { config, pkgs, ... }:
-    {
-      virtualisation.memorySize = 2046;
-      services.gocd-server.enable = true;
-    };
-};
-
-  testScript = ''
-    $gocd_server->start;
-    $gocd_server->waitForUnit("gocd-server");
-    $gocd_server->waitForOpenPort("8153");
-    $gocd_server->waitUntilSucceeds("curl -s -f localhost:8153/go");
-  '';
-})
