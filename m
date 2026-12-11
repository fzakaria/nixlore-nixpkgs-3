From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/bootvine: hold stage 2 until the test stops it
Date: Fri, 11 Dec 2026 19:36:16 +0000
Message-ID: <600978.patch.505b6f4b5406@nixpkgs.nixlore.dev>
In-Reply-To: <600978@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978/commits/505b6f4b54066a8b921fd602ded160452fb75df1
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hold-initrd and hold-stage2 ran util-linux's script, which is on the
search path of neither the initrd nor stage 2 units, so both failed at
once and held nothing. The subtests only passed while bootvine was still
on screen.

The initrd backdoor already holds the boot at initrd.target until
machine.switch_root(), so hold-initrd goes. hold-stage2 now blocks until
the test stops it, instead of polling for a file.
---
 nixos/tests/bootvine.nix | 50 +++++++++++++++++-----------------------
 1 file changed, 21 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/bootvine.nix b/nixos/tests/bootvine.nix
index 4720546d0381..13b0f1bf4b4d 100644
--- a/nixos/tests/bootvine.nix
+++ b/nixos/tests/bootvine.nix
@@ -7,39 +7,32 @@
     wvhulle
   ];
 
-  nodes.machine = {
-    testing.initrdBackdoor = true;
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      testing.initrdBackdoor = true;
 
-    # Hold the initrd and stage 2 up until test script can look at it
-    boot.initrd.systemd.services.hold-initrd = {
-      wantedBy = [ "initrd.target" ];
-      before = [ "initrd.target" ];
-      unitConfig.DefaultDependencies = false;
-      serviceConfig = {
-        Type = "oneshot";
-        ExecStart = "script 'until [ -e /run/release-initrd ]; do sleep 0.1; done'";
-      };
-    };
-    systemd.services = {
-      hold-stage2 = {
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          Type = "oneshot";
-          ExecStart = "script 'until [ -e /run/release-stage2 ]; do sleep 0.1; done'";
+      systemd.services = {
+        hold-stage2 = {
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            Type = "oneshot";
+            ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
+            SuccessExitStatus = "SIGTERM";
+          };
         };
+        # test script needs its shell while stage 2 is held
+        backdoor.before = [ "hold-stage2.service" ];
       };
-      # test script needs its shell while stage 2 is held
-      backdoor.before = [ "hold-stage2.service" ];
-    };
 
-    services.bootvine = {
-      enable = true;
-      settings = {
-        colors.tree.running-marker = "light-yellow";
-        timing.keep-final-frame-for = "500ms";
+      services.bootvine = {
+        enable = true;
+        settings = {
+          colors.tree.running-marker = "light-yellow";
+          timing.keep-final-frame-for = "500ms";
+        };
       };
     };
-  };
 
   testScript = /* python */ ''
     def foreground_terminal():
@@ -61,7 +54,6 @@
         retry(lambda _: "Initrd" in machine.succeed("cat /dev/vcs12"), timeout_seconds=30)
         machine.screenshot("1-initrd")
 
-    machine.succeed("touch /run/release-initrd")
     machine.switch_root()
 
     with subtest("bootvine keeps drawing in stage 2"):
@@ -69,7 +61,7 @@
         t.assertEqual(foreground_terminal(), "tty12")
         machine.screenshot("2-stage2")
 
-    machine.succeed("touch /run/release-stage2")
+    machine.systemctl("stop hold-stage2.service")
 
     with subtest("bootvine hands the console over in stage 2"):
         machine.wait_for_unit("multi-user.target")
