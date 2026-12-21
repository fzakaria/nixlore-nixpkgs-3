From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] linux_7_4: init at 7.4
Date: Mon, 21 Dec 2026 10:48:49 +0000
Message-ID: <605431.patch.4ca9697cf75d@nixpkgs.nixlore.dev>
In-Reply-To: <605431@nixpkgs.nixlore.dev>
References: <605431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605431/commits/4ca9697cf75d4298065110f7a8054be999f7d49a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221104849._W2CDUTQalUbfjhaGRTVxkFNe8I77SlZDrL9M7icaFE@z>

(cherry picked from commit 79bb6a76346fe47f006b40b01932b14d6b23f839)
---
 pkgs/os-specific/linux/kernel/common-config.nix |  8 ++++++++
 pkgs/os-specific/linux/kernel/kernels-org.json  |  5 +++++
 pkgs/top-level/aliases.nix                      |  2 ++
 pkgs/top-level/linux-kernels.nix                | 11 ++++++++++-
 4 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index f653fd024edf..0e9bf918d0e7 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -685,6 +685,9 @@ let
 
       # DAX requires 64BIT via ZONE_DEVICE and MEMORY_HOTPLUG.
       FS_DAX = lib.mkIf stdenv.hostPlatform.is64bit yes;
+      # DAX for virtiofs guests.
+      # Renamed from FUSE_DAX in 7.4, which made it no longer `default y`
+      FUSE_VDAX = lib.mkIf stdenv.hostPlatform.is64bit (whenAtLeast "7.4" yes);
 
       TMPFS = yes;
       TMPFS_POSIX_ACL = yes;
@@ -1071,6 +1074,7 @@ let
       # Enable the 9P cache to speed up NixOS VM tests.
       "9P_FSCACHE" = option yes;
       "9P_FS_POSIX_ACL" = option yes;
+      NET_9P_VSOCK = whenAtLeast "7.4" yes;
     };
 
     huge-page = {
@@ -1250,6 +1254,7 @@ let
         SERIAL_DEV_CTRL_TTYPORT = yes; # enables support for TTY serial devices
 
         BT_HCIBTUSB_MTK = yes; # MediaTek protocol support
+        BT_HCIBTUSB_QCOM = whenAtLeast "7.4" yes; # Qualcomm protocol support (QCC2072)
 
         BT_HCIUART = module; # required for BT devices with serial port interface (QCA6390)
         BT_HCIUART_BCM = option yes; # Broadcom Bluetooth support
@@ -1291,6 +1296,9 @@ let
 
         KEYBOARD_APPLESPI = lib.mkIf stdenv.hostPlatform.isx86 module;
 
+        # Defaults to LEDS_BRIGHTNESS_HW_CHANGED
+        LEDS_TRIGGERS_HW_CHANGED = whenAtLeast "7.4" yes;
+
         KEXEC_FILE = option yes;
         KEXEC_JUMP = option yes;
         KEXEC_HANDOVER = whenAtLeast "6.16" (option yes);
diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 85198a0df904..53d204fdf87f 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -28,5 +28,10 @@
         "version": "7.3.10",
         "hash": "sha256-QtDpenVz83e5jzcraaccTnVRyWlJN5FxNPB21JYQMKE=",
         "lts": false
+    },
+    "7.4": {
+        "version": "7.4",
+        "hash": "sha256-WeSkSScQEgwru7QwiiMBN9QOXDrd/aZW70QxU/AsXbY=",
+        "lts": false
     }
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 05bb774f490e..d99f38b8498c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1655,6 +1655,7 @@ mapAliases {
   linux_7_1 = linuxKernel.kernels.linux_7_1;
   linux_7_2 = linuxKernel.kernels.linux_7_2;
   linux_7_3 = linuxKernel.kernels.linux_7_3;
+  linux_7_4 = linuxKernel.kernels.linux_7_4;
   linux_ham = throw "linux_ham has been removed in favour of the standard kernel packages"; # Added 2025-06-24
   linux_hardened = throw "linux_hardened has been removed due to lack of maintenance"; # Added 2026-03-18
   linux_latest-libre = throw "linux_latest_libre has been removed due to lack of maintenance"; # Added 2025-10-01
@@ -1693,6 +1694,7 @@ mapAliases {
   linuxPackages_7_1 = linuxKernel.packages.linux_7_1;
   linuxPackages_7_2 = linuxKernel.packages.linux_7_2;
   linuxPackages_7_3 = linuxKernel.packages.linux_7_3;
+  linuxPackages_7_4 = linuxKernel.packages.linux_7_4;
   linuxPackages_ham = throw "linux_ham has been removed in favour of the standard kernel packages"; # Added 2025-06-24
   linuxPackages_hardened = throw "linuxPackages_hardened has been removed due to lack of maintenance"; # Added 2026-03-18
   linuxPackages_latest-libre = throw "linux_latest_libre has been removed due to lack of maintenance"; # Added 2025-10-01
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d9253da43f01..40182882bcee 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -84,6 +84,14 @@ in
           ];
         };
 
+        linux_7_4 = callPackage ../os-specific/linux/kernel/mainline.nix {
+          branch = "7.4";
+          kernelPatches = [
+            kernelPatches.bridge_stp_helper
+            kernelPatches.request_key_helper
+          ];
+        };
+
         linux_testing =
           let
             testing = callPackage ../os-specific/linux/kernel/mainline.nix {
@@ -630,6 +638,7 @@ in
     linux_6_12 = recurseIntoAttrs (packagesFor kernels.linux_6_12);
     linux_6_18 = recurseIntoAttrs (packagesFor kernels.linux_6_18);
     linux_7_3 = recurseIntoAttrs (packagesFor kernels.linux_7_3);
+    linux_7_4 = recurseIntoAttrs (packagesFor kernels.linux_7_4);
   }
   // lib.optionalAttrs config.allowAliases {
     linux_4_19 = throw "linux 4.19 was removed because it will reach its end of life within 24.11"; # Added 2024-09-21
@@ -700,7 +709,7 @@ in
   packageAliases = {
     linux_default = packages.linux_6_18;
     # Update this when adding the newest kernel major version!
-    linux_latest = packages.linux_7_3;
+    linux_latest = packages.linux_7_4;
   }
   // lib.optionalAttrs config.allowAliases {
     linux_mptcp = throw "'linux_mptcp' has been moved to https://github.com/teto/mptcp-flake";
