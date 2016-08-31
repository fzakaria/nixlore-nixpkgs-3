From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/59] i3wm: move test to module
Date: Wed, 31 Aug 2016 05:14:03 +0000
Message-ID: <18142.patch.38d49bfaa2fc@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/38d49bfaa2fca8b3fec4235f1ec2bf558ef69df6
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/i3.nix       |  4 +++
 .../x11/window-managers/tests/i3wm.nix        | 36 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/i3wm.nix                          | 33 -----------------
 4 files changed, 40 insertions(+), 34 deletions(-)
 create mode 100644 nixos/modules/services/x11/window-managers/tests/i3wm.nix
 delete mode 100644 nixos/tests/i3wm.nix

diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
index cfe9439b688c..c90ff9938e28 100644
--- a/nixos/modules/services/x11/window-managers/i3.nix
+++ b/nixos/modules/services/x11/window-managers/i3.nix
@@ -51,4 +51,8 @@ in
     (mkIf wmCfg.i3.enable (i3config "i3" pkgs.i3 wmCfg.i3))
     (mkIf wmCfg.i3-gaps.enable (i3config "i3-gaps" pkgs.i3-gaps wmCfg.i3-gaps))
   ];
+
+  meta.tests = {
+    i3wm = ./tests/i3wm.nix;
+  };
 }
diff --git a/nixos/modules/services/x11/window-managers/tests/i3wm.nix b/nixos/modules/services/x11/window-managers/tests/i3wm.nix
new file mode 100644
index 000000000000..5c378426a8a4
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/tests/i3wm.nix
@@ -0,0 +1,36 @@
+{ pkgs, ...} : {
+  name = "i3wm";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ aszlig ];
+  };
+
+  machine = { lib, pkgs, ... }: {
+    imports = [
+      <nixpkgs/nixos/tests/common/x11.nix>
+      <nixpkgs/nixos/tests/common/user-account.nix>
+    ];
+    services.xserver.displayManager.auto.user = "alice";
+    services.xserver.windowManager.default = lib.mkForce "i3";
+    services.xserver.windowManager.i3.enable = true;
+  };
+
+  testScript = { nodes, ... }: ''
+    $machine->waitForX;
+    $machine->waitForFile("/home/alice/.Xauthority");
+    $machine->succeed("xauth merge ~alice/.Xauthority");
+    $machine->waitForWindow(qr/first configuration/);
+    $machine->sleep(1);
+    $machine->screenshot("started");
+    $machine->sendKeys("ret");
+    $machine->sleep(1);
+    $machine->sendKeys("alt");
+    $machine->sleep(1);
+    $machine->screenshot("configured");
+    $machine->sendKeys("ret");
+    $machine->sleep(2);
+    $machine->sendKeys("alt-ret");
+    $machine->waitForWindow(qr/machine.*alice/);
+    $machine->sleep(1);
+    $machine->screenshot("terminal");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index c56b2670fbfe..1a47cbbd3750 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -270,7 +270,6 @@ in rec {
   tests.fleet = hydraJob (import tests/fleet.nix { system = "x86_64-linux"; });
   #tests.gitlab = callTest tests/gitlab.nix {};
   tests.hibernate = callTest tests/hibernate.nix {};
-  tests.i3wm = callTest tests/i3wm.nix {};
   tests.installer = callSubTests tests/installer.nix {};
   tests.influxdb = callTest tests/influxdb.nix {};
   tests.ipv6 = callTest tests/ipv6.nix {};
diff --git a/nixos/tests/i3wm.nix b/nixos/tests/i3wm.nix
deleted file mode 100644
index 4685992d7a05..000000000000
--- a/nixos/tests/i3wm.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "i3wm";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ aszlig ];
-  };
-
-  machine = { lib, pkgs, ... }: {
-    imports = [ ./common/x11.nix ./common/user-account.nix ];
-    services.xserver.displayManager.auto.user = "alice";
-    services.xserver.windowManager.default = lib.mkForce "i3";
-    services.xserver.windowManager.i3.enable = true;
-  };
-
-  testScript = { nodes, ... }: ''
-    $machine->waitForX;
-    $machine->waitForFile("/home/alice/.Xauthority");
-    $machine->succeed("xauth merge ~alice/.Xauthority");
-    $machine->waitForWindow(qr/first configuration/);
-    $machine->sleep(1);
-    $machine->screenshot("started");
-    $machine->sendKeys("ret");
-    $machine->sleep(1);
-    $machine->sendKeys("alt");
-    $machine->sleep(1);
-    $machine->screenshot("configured");
-    $machine->sendKeys("ret");
-    $machine->sleep(2);
-    $machine->sendKeys("alt-ret");
-    $machine->waitForWindow(qr/machine.*alice/);
-    $machine->sleep(1);
-    $machine->screenshot("terminal");
-  '';
-})
