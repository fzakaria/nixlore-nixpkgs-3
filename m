From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/59] munin test: move to module
Date: Wed, 31 Aug 2016 05:14:09 +0000
Message-ID: <18142.patch.9c41ea49a0d5@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/9c41ea49a0d58f91f787bba56489a0c49cbfdcee
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/munin.nix   |  4 +++
 .../services/monitoring/tests/munin.nix       | 35 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/munin.nix                         | 35 -------------------
 4 files changed, 39 insertions(+), 36 deletions(-)
 create mode 100644 nixos/modules/services/monitoring/tests/munin.nix
 delete mode 100644 nixos/tests/munin.nix

diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
index aaa041ad4cd6..fa97b613e318 100644
--- a/nixos/modules/services/monitoring/munin.nix
+++ b/nixos/modules/services/monitoring/munin.nix
@@ -201,4 +201,8 @@ in
     '';
 
   })];
+
+  meta.tests = {
+    munin = ./tests/munin.nix;
+  };
 }
diff --git a/nixos/modules/services/monitoring/tests/munin.nix b/nixos/modules/services/monitoring/tests/munin.nix
new file mode 100644
index 000000000000..c9ace478a856
--- /dev/null
+++ b/nixos/modules/services/monitoring/tests/munin.nix
@@ -0,0 +1,35 @@
+# This test runs basic munin setup with node and cron job running on the same
+# machine.
+
+{ pkgs, ...} : {
+  name = "munin";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ domenkozar eelco chaoflow ];
+  };
+
+  nodes = {
+    one =
+      { config, pkgs, ... }:
+        {
+          services = {
+           munin-node.enable = true;
+           munin-cron = {
+             enable = true;
+             hosts = ''
+               [${config.networking.hostName}]
+               address localhost
+             '';
+           };
+          };
+          systemd.services.munin-node.serviceConfig.TimeoutStartSec = "3min";
+        };
+    };
+
+  testScript = ''
+    startAll;
+
+    $one->waitForUnit("munin-node.service");
+    $one->waitForFile("/var/lib/munin/one/one-uptime-uptime-g.rrd");
+    $one->waitForFile("/var/www/munin/one/index.html");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index ed9565bd99d5..ebd6189f98ab 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -282,7 +282,6 @@ in rec {
   tests.misc = callTest tests/misc.nix {};
   tests.mongodb = callTest tests/mongodb.nix {};
   tests.mumble = callTest tests/mumble.nix {};
-  tests.munin = callTest tests/munin.nix {};
   tests.mysql = callTest tests/mysql.nix {};
   tests.mysqlReplication = callTest tests/mysql-replication.nix {};
   tests.nat.firewall = callTest tests/nat.nix { withFirewall = true; };
diff --git a/nixos/tests/munin.nix b/nixos/tests/munin.nix
deleted file mode 100644
index 50746d17b451..000000000000
--- a/nixos/tests/munin.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-# This test runs basic munin setup with node and cron job running on the same
-# machine.
-
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "munin";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ domenkozar eelco chaoflow ];
-  };
-
-  nodes = {
-    one =
-      { config, pkgs, ... }:
-        {
-          services = {
-           munin-node.enable = true;
-           munin-cron = {
-             enable = true;
-             hosts = ''
-               [${config.networking.hostName}]
-               address localhost
-             '';
-           };
-          };
-          systemd.services.munin-node.serviceConfig.TimeoutStartSec = "3min";
-        };
-    };
-
-  testScript = ''
-    startAll;
-
-    $one->waitForUnit("munin-node.service");
-    $one->waitForFile("/var/lib/munin/one/one-uptime-uptime-g.rrd");
-    $one->waitForFile("/var/www/munin/one/index.html");
-  '';
-})
