From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/59] lightdm test: move to module
Date: Wed, 31 Aug 2016 05:14:37 +0000
Message-ID: <18142.patch.79cc80ead333@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/79cc80ead333301a5b775d4550ec125c2458c337
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/lightdm.nix |  4 +++
 .../x11/display-managers/tests/lightdm.nix    | 29 +++++++++++++++++++
 nixos/tests/lightdm.nix                       | 29 -------------------
 3 files changed, 33 insertions(+), 29 deletions(-)
 create mode 100644 nixos/modules/services/x11/display-managers/tests/lightdm.nix
 delete mode 100644 nixos/tests/lightdm.nix

diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 33cd51f37c68..91d13a6567fb 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -250,4 +250,8 @@ in
     services.xserver.tty     = null; # We might start multiple X servers so let the tty increment themselves..
     services.xserver.display = null; # We specify our own display (and logfile) in xserver-wrapper up there
   };
+
+  meta.tests = {
+    lightdm = ./tests/lightdm.nix;
+  };
 }
diff --git a/nixos/modules/services/x11/display-managers/tests/lightdm.nix b/nixos/modules/services/x11/display-managers/tests/lightdm.nix
new file mode 100644
index 000000000000..d660ebd74cc5
--- /dev/null
+++ b/nixos/modules/services/x11/display-managers/tests/lightdm.nix
@@ -0,0 +1,29 @@
+{ pkgs, ...} : {
+  name = "lightdm";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ aszlig ];
+  };
+
+  machine = { lib, ... }: {
+    imports = [ <nixpkgs/nixos/tests/common/user-account.nix> ];
+    services.xserver.enable = true;
+    services.xserver.displayManager.lightdm.enable = true;
+    services.xserver.windowManager.default = "icewm";
+    services.xserver.windowManager.icewm.enable = true;
+    services.xserver.desktopManager.default = "none";
+  };
+
+  enableOCR = true;
+
+  testScript = { nodes, ... }: let
+    user = nodes.machine.config.users.extraUsers.alice;
+  in ''
+    startAll;
+    $machine->waitForText(qr/${user.description}/);
+    $machine->screenshot("lightdm");
+    $machine->sendChars("${user.password}\n");
+    $machine->waitForFile("/home/alice/.Xauthority");
+    $machine->succeed("xauth merge ~alice/.Xauthority");
+    $machine->waitForWindow("^IceWM ");
+  '';
+}
diff --git a/nixos/tests/lightdm.nix b/nixos/tests/lightdm.nix
deleted file mode 100644
index d660ebd74cc5..000000000000
--- a/nixos/tests/lightdm.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ pkgs, ...} : {
-  name = "lightdm";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ aszlig ];
-  };
-
-  machine = { lib, ... }: {
-    imports = [ <nixpkgs/nixos/tests/common/user-account.nix> ];
-    services.xserver.enable = true;
-    services.xserver.displayManager.lightdm.enable = true;
-    services.xserver.windowManager.default = "icewm";
-    services.xserver.windowManager.icewm.enable = true;
-    services.xserver.desktopManager.default = "none";
-  };
-
-  enableOCR = true;
-
-  testScript = { nodes, ... }: let
-    user = nodes.machine.config.users.extraUsers.alice;
-  in ''
-    startAll;
-    $machine->waitForText(qr/${user.description}/);
-    $machine->screenshot("lightdm");
-    $machine->sendChars("${user.password}\n");
-    $machine->waitForFile("/home/alice/.Xauthority");
-    $machine->succeed("xauth merge ~alice/.Xauthority");
-    $machine->waitForWindow("^IceWM ");
-  '';
-}
