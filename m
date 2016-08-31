From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/59] smokeping test: move to module
Date: Wed, 31 Aug 2016 05:14:17 +0000
Message-ID: <18142.patch.21beb7e6689c@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/21beb7e6689ce1acf764a172488705127cf061fb
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/smokeping.nix |  5 ++-
 .../services/networking/tests/smokeping.nix   | 31 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/smokeping.nix                     | 31 -------------------
 4 files changed, 35 insertions(+), 33 deletions(-)
 create mode 100644 nixos/modules/services/networking/tests/smokeping.nix
 delete mode 100644 nixos/tests/smokeping.nix

diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
index f7a5926dc64b..e83ff64f9253 100644
--- a/nixos/modules/services/networking/smokeping.nix
+++ b/nixos/modules/services/networking/smokeping.nix
@@ -257,5 +257,8 @@ in
       script = ''${pkgs.thttpd}/bin/thttpd -u ${cfg.user} -c "**.fcgi" -d ${smokepingHome} -p ${builtins.toString cfg.port} -D'';
     };
   };
-}
 
+  meta.tests = {
+    smokeping = ./tests/smokeping.nix;
+  };
+}
diff --git a/nixos/modules/services/networking/tests/smokeping.nix b/nixos/modules/services/networking/tests/smokeping.nix
new file mode 100644
index 000000000000..cb978724d294
--- /dev/null
+++ b/nixos/modules/services/networking/tests/smokeping.nix
@@ -0,0 +1,31 @@
+{ pkgs, ...} : {
+  name = "smokeping";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ cransom ];
+  };
+
+  nodes = {
+    sm =
+      { pkgs, config, ... }:
+      {
+        services.smokeping = {
+          enable = true;
+          port = 8081;
+          probeConfig = ''
+            + FPing
+            binary = ${pkgs.fping}/bin/fping
+            offset = 0%
+          '';
+        };
+      };
+  };
+
+  testScript = ''
+    startAll;
+    $sm->waitForUnit("smokeping");
+    $sm->waitForUnit("thttpd");
+    $sm->waitForFile("/var/lib/smokeping/data/Local/LocalMachine.rrd");
+    $sm->succeed("curl -s -f localhost:8081/smokeping.fcgi?target=Local");
+    $sm->succeed("ls /var/lib/smokeping/cache/Local/LocalMachine_mini.png");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 87f2468a7a5c..14dbf9ce17f6 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -298,7 +298,6 @@ in rec {
   tests.runInMachine = callTest tests/run-in-machine.nix {};
   tests.samba = callTest tests/samba.nix {};
   tests.simple = callTest tests/simple.nix {};
-  tests.smokeping = callTest tests/smokeping.nix {};
   tests.taskserver = callTest tests/taskserver.nix {};
   tests.tomcat = callTest tests/tomcat.nix {};
   tests.udisks2 = callTest tests/udisks2.nix {};
diff --git a/nixos/tests/smokeping.nix b/nixos/tests/smokeping.nix
deleted file mode 100644
index 324f83147e00..000000000000
--- a/nixos/tests/smokeping.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "smokeping";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ cransom ];
-  };
-
-  nodes = {
-    sm =
-      { pkgs, config, ... }:
-      {
-        services.smokeping = {
-          enable = true;
-          port = 8081;
-          probeConfig = ''
-            + FPing
-            binary = ${pkgs.fping}/bin/fping
-            offset = 0%
-          '';
-        };
-      };
-  };
-
-  testScript = ''
-    startAll;
-    $sm->waitForUnit("smokeping");
-    $sm->waitForUnit("thttpd");
-    $sm->waitForFile("/var/lib/smokeping/data/Local/LocalMachine.rrd");
-    $sm->succeed("curl -s -f localhost:8081/smokeping.fcgi?target=Local");
-    $sm->succeed("ls /var/lib/smokeping/cache/Local/LocalMachine_mini.png");
-  '';
-})
