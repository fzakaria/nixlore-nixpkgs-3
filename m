From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xone: use in-tree xpad instead of xpad-noone
Date: Sun, 27 Dec 2026 13:31:02 +0000
Message-ID: <608048.patch.14194e73d2bf@nixpkgs.nixlore.dev>
In-Reply-To: <608048@nixpkgs.nixlore.dev>
References: <608048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608048/commits/14194e73d2bf72f1ea5616d19641349c0c6852c0
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Align hardware.xone with upstream
https://github.com/dlundqvist/xone/pull/289 so NixOS relies on the
mainline xpad driver where possible instead of pulling in xpad-noone
(previously added in https://github.com/NixOS/nixpkgs/pull/396794).

Assisted-by: Antigravity 1.5.29 (Gemini 4 Neon)
---
 nixos/modules/hardware/xone.nix         |  5 +++--
 nixos/tests/all-tests.nix               |  1 +
 nixos/tests/xone.nix                    | 25 +++++++++++++++++++++++++
 pkgs/os-specific/linux/xone/default.nix |  3 +++
 4 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/xone.nix

diff --git a/nixos/modules/hardware/xone.nix b/nixos/modules/hardware/xone.nix
index a20f4e9451ff..41c47b36e6a1 100644
--- a/nixos/modules/hardware/xone.nix
+++ b/nixos/modules/hardware/xone.nix
@@ -15,13 +15,14 @@ in
   config = lib.mkIf cfg.enable {
     boot = {
       blacklistedKernelModules = [
-        "xpad"
         "mt76x2u"
       ];
+      extraModprobeConfig = ''
+        softdep xpad pre: xone_wired
+      '';
       extraModulePackages = with config.boot.kernelPackages; [ xone ];
     };
     hardware.firmware = [ pkgs.xone-dongle-firmware ];
-    hardware.xpad-noone.enable = lib.mkDefault true;
   };
 
   meta = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c0a66aec395a..c9f513b09c38 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2094,6 +2094,7 @@ in
   xinetd = runTest ./xinetd.nix;
   xmonad = runTest ./xmonad.nix;
   xmonad-xdg-autostart = runTest ./xmonad-xdg-autostart.nix;
+  xone = runTest ./xone.nix;
   xpadneo = runTest ./xpadneo.nix;
   xpra = runTest ./xpra.nix;
   xray = import ./xray.nix { inherit runTest; };
diff --git a/nixos/tests/xone.nix b/nixos/tests/xone.nix
new file mode 100644
index 000000000000..1ccb9dfaf699
--- /dev/null
+++ b/nixos/tests/xone.nix
@@ -0,0 +1,25 @@
+{ lib, ... }:
+{
+  name = "xone";
+  meta.maintainers = with lib.maintainers; [ tomfitzhenry ];
+
+  nodes.machine = {
+    hardware.xone.enable = true;
+    # Avoid unfree xone-dongle-firmware, which fails evaluation in Hydra tests.
+    hardware.firmware = lib.mkForce [ ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    machine.fail("modinfo xpad-noone")
+    machine.succeed("modprobe -b 'usb:v045Ep028Ed0000dc00dsc00dp00icFFisc5Dip01in00'")
+    machine.succeed("modprobe -b 'usb:v045Ep02FEd0000dc00dsc00dp00ic00isc00ip00in00'")
+
+    mods = machine.succeed("cut -d' ' -f1 /proc/modules").splitlines()
+    # /proc/modules is reverse load order, so xone_wired must appear after xpad.
+    assert mods.index("xpad") < mods.index("xone_wired"), mods
+    assert "xone_dongle" in mods, mods
+    assert "mt76x2u" not in mods, mods
+  '';
+}
diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index c738a1cf13a9..2a865a7eed15 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   kernel,
   kernelModuleMakeFlags,
+  nixosTests,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xone";
@@ -34,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
   installTargets = [ "modules_install" ];
 
+  passthru.tests.xone = nixosTests.xone;
+
   meta = {
     description = "Linux kernel driver for Xbox One and Xbox Series X|S accessories";
     homepage = "https://github.com/dlundqvist/xone";
