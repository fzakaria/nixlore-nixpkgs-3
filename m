From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Tue, 11 Sep 2018 19:23:28 +0000
Message-ID: <46541.patch.55052c46bad3@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541/commits/55052c46bad3115a89c4fce5ba1e9177666ad525
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables usage of thin and cache volumes without ugly hacks
(see #15516). With my conifiguration on 18.03, size of initrd before
this change is 12470611 and after is 13542353, only 8.6% increase.
These files are added to extra-utils:

lrwxrwxrwx      11 result/bin/cache_check -> pdata_tools
lrwxrwxrwx      11 result/bin/cache_dump -> pdata_tools
lrwxrwxrwx      11 result/bin/cache_metadata_size -> pdata_tools
lrwxrwxrwx      11 result/bin/cache_repair -> pdata_tools
lrwxrwxrwx      11 result/bin/cache_restore -> pdata_tools
lrwxrwxrwx      11 result/bin/era_check -> pdata_tools
lrwxrwxrwx      11 result/bin/era_dump -> pdata_tools
lrwxrwxrwx      11 result/bin/era_invalidate -> pdata_tools
lrwxrwxrwx      11 result/bin/era_restore -> pdata_tools
-r-xr-xr-x 1350576 result/bin/pdata_tools
lrwxrwxrwx      11 result/bin/thin_check -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_delta -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_dump -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_ls -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_metadata_size -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_repair -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_restore -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_rmap -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_trim -> pdata_tools
-r-xr-xr-x    7016 result/lib/libaio.so.1
-r-xr-xr-x  221072 result/lib/libexpat.so.1
-r--r--r--  100608 result/lib/libgcc_s.so.1
-r-xr-xr-x 1558864 result/lib/libstdc++.so.6

Fixes #15516
---
 nixos/modules/system/boot/stage-1.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index f58b68cb3353..501c86f4e659 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -112,6 +112,11 @@ let
       copy_bin_and_libs ${pkgs.lvm2}/sbin/dmsetup
       copy_bin_and_libs ${pkgs.lvm2}/sbin/lvm
 
+      # Copy tools for thin provisioned and cache LVM volumes 
+      for BIN in ${pkgs.thin-provisioning-tools}/{s,}bin/*; do
+        copy_bin_and_libs $BIN
+      done
+
       # Add RAID mdadm tool.
       copy_bin_and_libs ${pkgs.mdadm}/sbin/mdadm
       copy_bin_and_libs ${pkgs.mdadm}/sbin/mdmon
@@ -285,6 +290,10 @@ let
     '';
   };
 
+  lvmConf = "global {\n" + (concatMapStrings
+    (bin: "  ${bin}_executable = ${extraUtils}/bin/${bin}\n")
+    [ "thin_check" "thin_dump" "thin_repair" "cache_check" "cache_dump" "cache_repair" ])
+    + "}\n";
 
   # The closure of the init script of boot stage 1 is what we put in
   # the initial RAM disk.
@@ -298,6 +307,9 @@ let
         { object = pkgs.writeText "mdadm.conf" config.boot.initrd.mdadmConf;
           symlink = "/etc/mdadm.conf";
         }
+        { object = pkgs.writeText "lvm.conf" lvmConf;
+          symlink = "/etc/lvm/lvm.conf";
+        }
         { object = pkgs.runCommand "initrd-kmod-blacklist-ubuntu"
             { src = "${pkgs.kmod-blacklist-ubuntu}/modprobe.conf"; }
             ''
