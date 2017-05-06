From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/hardware/all-firmware: add enableAllUnfreeFirmware
Date: Sat, 06 May 2017 21:42:48 +0000
Message-ID: <25567.patch.b2f36580e0ae@nixpkgs.nixlore.dev>
In-Reply-To: <25567@nixpkgs.nixlore.dev>
References: <25567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25567/commits/b2f36580e0ae6981f9695dedec22d99f8a3d2d64
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By introducing `broadcom-bt-firmware`, lots of machines stopped evaluating.
We need a separate option for those firmwares.
---
 nixos/modules/hardware/all-firmware.nix | 33 +++++++++++++++++--------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 6e7f0bb491a1..07188c107d85 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -12,7 +12,14 @@ with lib;
       default = false;
       type = types.bool;
       description = ''
-        Turn on this option if you want to enable all the firmware shipped in linux-firmware.
+        Turn on this option if you want to enable all the firmware shipped in linux-firmware. For unfree firmware, see <literal>hardware.enableAllUnfreeFirmware</literal>.
+      '';
+    };
+    hardware.enableAllUnfreeFirmware = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Turn on this option if you want to enable all the firmware shipped in linux-firmware that has an unfree license.
       '';
     };
 
@@ -21,14 +28,20 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.hardware.enableAllFirmware {
-    hardware.firmware = with pkgs; [
-      broadcom-bt-firmware
-      firmwareLinuxNonfree
-      intel2200BGFirmware
-      rtl8723bs-firmware
-      rtl8192su-firmware
-    ];
-  };
+  config = mkMerge [
+    (mkIf config.hardware.enableAllFirmware {
+      hardware.firmware = with pkgs; [
+        firmwareLinuxNonfree
+        intel2200BGFirmware
+        rtl8723bs-firmware
+        rtl8192su-firmware
+      ];
+    })
+    (mkIf config.hardware.enableAllUnfreeFirmware {
+      hardware.firmware = with pkgs; [
+        broadcom-bt-firmware
+      ];
+    })
+  ];
 
 }
