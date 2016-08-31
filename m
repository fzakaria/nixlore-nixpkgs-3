From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/59] xfce test: move to module
Date: Wed, 31 Aug 2016 05:14:21 +0000
Message-ID: <18142.patch.54e3accd2dc6@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/54e3accd2dc62d9c90ea7a5203a9573f89fc1468
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/tests/xfce.nix       | 42 +++++++++++++++++++
 .../services/x11/desktop-managers/xfce.nix    |  4 ++
 nixos/release.nix                             |  1 -
 nixos/tests/xfce.nix                          | 42 -------------------
 4 files changed, 46 insertions(+), 43 deletions(-)
 create mode 100644 nixos/modules/services/x11/desktop-managers/tests/xfce.nix
 delete mode 100644 nixos/tests/xfce.nix

diff --git a/nixos/modules/services/x11/desktop-managers/tests/xfce.nix b/nixos/modules/services/x11/desktop-managers/tests/xfce.nix
new file mode 100644
index 000000000000..0dd2ccaaaf86
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/tests/xfce.nix
@@ -0,0 +1,42 @@
+{ pkgs, ...} : {
+  name = "xfce";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ eelco chaoflow shlevy ];
+  };
+
+  machine =
+    { config, pkgs, ... }:
+
+    { imports = [ <nixpkgs/nixos/tests/common/user-account.nix> ];
+
+      services.xserver.enable = true;
+
+      services.xserver.displayManager.auto.enable = true;
+      services.xserver.displayManager.auto.user = "alice";
+
+      services.xserver.desktopManager.xfce.enable = true;
+
+      environment.systemPackages = [ pkgs.xorg.xmessage ];
+    };
+
+  testScript =
+    ''
+      $machine->waitForX;
+      $machine->waitForFile("/home/alice/.Xauthority");
+      $machine->succeed("xauth merge ~alice/.Xauthority");
+      $machine->waitForWindow(qr/xfce4-panel/);
+      $machine->sleep(10);
+
+      # Check that logging in has given the user ownership of devices.
+      $machine->succeed("getfacl /dev/snd/timer | grep -q alice");
+
+      $machine->succeed("su - alice -c 'DISPLAY=:0.0 xfce4-terminal &'");
+      $machine->waitForWindow(qr/Terminal/);
+      $machine->sleep(10);
+      $machine->screenshot("screen");
+
+      # Ensure that the X server does proper access control.
+      $machine->mustFail("su - bob -c 'DISPLAY=:0.0 xmessage Foo'");
+      $machine->mustFail("su - bob -c 'DISPLAY=:0 xmessage Foo'");
+    '';
+}
diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 530468be5f96..f2c801e20681 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -118,4 +118,8 @@ in
 
   };
 
+  meta.tests = {
+    xfce = ./tests/xfce.nix;
+  };
+
 }
diff --git a/nixos/release.nix b/nixos/release.nix
index 3c2bb77fd7d7..d315a66e5eff 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -299,7 +299,6 @@ in rec {
   tests.samba = callTest tests/samba.nix {};
   tests.simple = callTest tests/simple.nix {};
   tests.virtualbox = callSubTests tests/virtualbox.nix { system = "x86_64-linux"; };
-  tests.xfce = callTest tests/xfce.nix {};
   tests.module = moduleTests {
     cadvisor = { systems = [ "x86_64-linux" ]; };
     kubernetes = { systems = [ "x86_64-linux" ]; };
diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
deleted file mode 100644
index c8b18f122658..000000000000
--- a/nixos/tests/xfce.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "xfce";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ eelco chaoflow shlevy ];
-  };
-
-  machine =
-    { config, pkgs, ... }:
-
-    { imports = [ ./common/user-account.nix ];
-
-      services.xserver.enable = true;
-
-      services.xserver.displayManager.auto.enable = true;
-      services.xserver.displayManager.auto.user = "alice";
-
-      services.xserver.desktopManager.xfce.enable = true;
-
-      environment.systemPackages = [ pkgs.xorg.xmessage ];
-    };
-
-  testScript =
-    ''
-      $machine->waitForX;
-      $machine->waitForFile("/home/alice/.Xauthority");
-      $machine->succeed("xauth merge ~alice/.Xauthority");
-      $machine->waitForWindow(qr/xfce4-panel/);
-      $machine->sleep(10);
-
-      # Check that logging in has given the user ownership of devices.
-      $machine->succeed("getfacl /dev/snd/timer | grep -q alice");
-
-      $machine->succeed("su - alice -c 'DISPLAY=:0.0 xfce4-terminal &'");
-      $machine->waitForWindow(qr/Terminal/);
-      $machine->sleep(10);
-      $machine->screenshot("screen");
-
-      # Ensure that the X server does proper access control.
-      $machine->mustFail("su - bob -c 'DISPLAY=:0.0 xmessage Foo'");
-      $machine->mustFail("su - bob -c 'DISPLAY=:0 xmessage Foo'");
-    '';
-})
