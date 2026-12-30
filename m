From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xone: add wired.enable option
Date: Wed, 30 Dec 2026 12:22:06 +0000
Message-ID: <609410.patch.6c3154419a5d@nixpkgs.nixlore.dev>
In-Reply-To: <609410@nixpkgs.nixlore.dev>
References: <609410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609410/commits/6c3154419a5d85a8f29ea1852836303524beab97
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling hardware.xone unconditionally configures xone_wired as a
softdep for xpad. Users who only use the Xbox Wireless Dongle may want
the in-tree xpad driver to handle wired controllers without loading
xone_wired.

This addresses https://github.com/NixOS/nixpkgs/issues/576408 without
packaging xonedo.

Assisted-by: Antigravity 1.5.29 (Gemini 4 Neon)
---
 nixos/modules/hardware/xone.nix | 17 +++++++++++++++--
 nixos/tests/xone.nix            | 27 +++++++++++++++++++++++----
 2 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/hardware/xone.nix b/nixos/modules/hardware/xone.nix
index 41c47b36e6a1..27a6c073abaf 100644
--- a/nixos/modules/hardware/xone.nix
+++ b/nixos/modules/hardware/xone.nix
@@ -10,14 +10,27 @@ in
 {
   options.hardware.xone = {
     enable = lib.mkEnableOption "the xone driver for Xbox One and Xbox Series X|S accessories";
+
+    wired.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to use xone's wired transport (`xone_wired`) for wired Xbox One
+        and Xbox Series X|S controllers.
+
+        Disable this if you only use the Xbox Wireless Dongle and want the
+        in-tree `xpad` driver to handle wired controllers.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
     boot = {
       blacklistedKernelModules = [
         "mt76x2u"
-      ];
-      extraModprobeConfig = ''
+      ]
+      ++ lib.optional (!cfg.wired.enable) "xone_wired";
+      extraModprobeConfig = lib.mkIf cfg.wired.enable ''
         softdep xpad pre: xone_wired
       '';
       extraModulePackages = with config.boot.kernelPackages; [ xone ];
diff --git a/nixos/tests/xone.nix b/nixos/tests/xone.nix
index 1ccb9dfaf699..dbd6f41164c3 100644
--- a/nixos/tests/xone.nix
+++ b/nixos/tests/xone.nix
@@ -3,14 +3,24 @@
   name = "xone";
   meta.maintainers = with lib.maintainers; [ tomfitzhenry ];
 
-  nodes.machine = {
-    hardware.xone.enable = true;
-    # Avoid unfree xone-dongle-firmware, which fails evaluation in Hydra tests.
-    hardware.firmware = lib.mkForce [ ];
+  nodes = {
+    machine = {
+      hardware.xone.enable = true;
+      # Avoid unfree xone-dongle-firmware, which fails evaluation in Hydra tests.
+      hardware.firmware = lib.mkForce [ ];
+    };
+
+    dongleOnly = {
+      hardware.xone.enable = true;
+      hardware.xone.wired.enable = false;
+      hardware.firmware = lib.mkForce [ ];
+    };
   };
 
   testScript = ''
+    start_all()
     machine.wait_for_unit("multi-user.target")
+    dongleOnly.wait_for_unit("multi-user.target")
 
     machine.fail("modinfo xpad-noone")
     machine.succeed("modprobe -b 'usb:v045Ep028Ed0000dc00dsc00dp00icFFisc5Dip01in00'")
@@ -21,5 +31,14 @@
     assert mods.index("xpad") < mods.index("xone_wired"), mods
     assert "xone_dongle" in mods, mods
     assert "mt76x2u" not in mods, mods
+
+    dongleOnly.succeed("modprobe -b 'usb:v045Ep028Ed0000dc00dsc00dp00icFFisc5Dip01in00'")
+    dongleOnly.succeed("modprobe -b 'usb:v045Ep02FEd0000dc00dsc00dp00ic00isc00ip00in00'")
+
+    mods = dongleOnly.succeed("cut -d' ' -f1 /proc/modules").splitlines()
+    assert "xpad" in mods, mods
+    assert "xone_dongle" in mods, mods
+    assert "xone_wired" not in mods, mods
+    assert "mt76x2u" not in mods, mods
   '';
 }
