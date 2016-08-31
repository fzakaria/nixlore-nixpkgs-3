From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/59] sddm test: move to module
Date: Wed, 31 Aug 2016 05:14:15 +0000
Message-ID: <18142.patch.0ecc0f96fb85@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/0ecc0f96fb853238b86bd7b77d6afc71ecaef16c
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/sddm.nix    |  4 +++
 .../x11/display-managers/tests/sddm.nix       | 30 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/sddm.nix                          | 30 -------------------
 4 files changed, 34 insertions(+), 31 deletions(-)
 create mode 100644 nixos/modules/services/x11/display-managers/tests/sddm.nix
 delete mode 100644 nixos/tests/sddm.nix

diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index c79893e77aa6..6d1dbce4a89f 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -255,4 +255,8 @@ in
     users.extraGroups.sddm.gid = config.ids.gids.sddm;
 
   };
+
+  meta.tests = {
+    sddm = ./tests/sddm.nix;
+  };
 }
diff --git a/nixos/modules/services/x11/display-managers/tests/sddm.nix b/nixos/modules/services/x11/display-managers/tests/sddm.nix
new file mode 100644
index 000000000000..4535dce778fa
--- /dev/null
+++ b/nixos/modules/services/x11/display-managers/tests/sddm.nix
@@ -0,0 +1,30 @@
+{ pkgs, ...} : {
+  name = "sddm";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ ttuegel ];
+  };
+
+  machine = { lib, ... }: {
+    imports = [ <nixpkgs/nixos/tests/common/user-account.nix> ];
+    services.xserver.enable = true;
+    services.xserver.displayManager.sddm = {
+      enable = true;
+      autoLogin = {
+        enable = true;
+        user = "alice";
+      };
+    };
+    services.xserver.windowManager.default = "icewm";
+    services.xserver.windowManager.icewm.enable = true;
+    services.xserver.desktopManager.default = "none";
+  };
+
+  enableOCR = true;
+
+  testScript = { nodes, ... }: ''
+    startAll;
+    $machine->waitForFile("/home/alice/.Xauthority");
+    $machine->succeed("xauth merge ~alice/.Xauthority");
+    $machine->waitForWindow("^IceWM ");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index be457214084b..6601065c3061 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -298,7 +298,6 @@ in rec {
   tests.quake3 = callTest tests/quake3.nix {};
   tests.runInMachine = callTest tests/run-in-machine.nix {};
   tests.samba = callTest tests/samba.nix {};
-  tests.sddm = callTest tests/sddm.nix {};
   tests.simple = callTest tests/simple.nix {};
   tests.smokeping = callTest tests/smokeping.nix {};
   tests.taskserver = callTest tests/taskserver.nix {};
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
deleted file mode 100644
index 22a9e1bd2c7c..000000000000
--- a/nixos/tests/sddm.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "sddm";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ ttuegel ];
-  };
-
-  machine = { lib, ... }: {
-    imports = [ ./common/user-account.nix ];
-    services.xserver.enable = true;
-    services.xserver.displayManager.sddm = {
-      enable = true;
-      autoLogin = {
-        enable = true;
-        user = "alice";
-      };
-    };
-    services.xserver.windowManager.default = "icewm";
-    services.xserver.windowManager.icewm.enable = true;
-    services.xserver.desktopManager.default = "none";
-  };
-
-  enableOCR = true;
-
-  testScript = { nodes, ... }: ''
-    startAll;
-    $machine->waitForFile("/home/alice/.Xauthority");
-    $machine->succeed("xauth merge ~alice/.Xauthority");
-    $machine->waitForWindow("^IceWM ");
-  '';
-})
