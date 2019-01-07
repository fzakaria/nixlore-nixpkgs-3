From: "Adrian Parvin D. Ouano" <adrianparvino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add support for mounting files encrypted with luks
Date: Mon, 07 Jan 2019 21:12:14 +0000
Message-ID: <53600.patch.340982901828@nixpkgs.nixlore.dev>
In-Reply-To: <53600@nixpkgs.nixlore.dev>
References: <53600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53600/commits/340982901828d0b01a4fb46054b4b6a4961a1c20
X-GitHub-Login: adrianparvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 43 ++++++++++++++---------
 nixos/modules/system/boot/stage-1.nix     | 40 +++++++++++++++------
 2 files changed, 56 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 6dafc6cddde7..50487b3e98ad 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -260,7 +260,7 @@ checkFS() {
         return 0
     fi
 
-    # Device might be already mounted manually 
+    # Device might be already mounted manually
     # e.g. NBD-device or the host filesystem of the file which contains encrypted root fs
     if mount | grep -q "^$device on "; then
         echo "skip checking already mounted $device"
@@ -329,24 +329,35 @@ mountFS() {
     # Filter out x- options, which busybox doesn't do yet.
     local optionsFiltered="$(IFS=,; for i in $options; do if [ "${i:0:2}" != "x-" ]; then echo -n $i,; fi; done)"
 
-    echo "$device /mnt-root$mountPoint $fsType $optionsFiltered" >> /etc/fstab
-
     checkFS "$device" "$fsType"
 
     # Optionally resize the filesystem.
-    case $options in
-        *x-nixos.autoresize*)
-            if [ "$fsType" = ext2 -o "$fsType" = ext3 -o "$fsType" = ext4 ]; then
-                echo "resizing $device..."
-                e2fsck -fp "$device"
-                resize2fs "$device"
-            elif [ "$fsType" = f2fs ]; then
-                echo "resizing $device..."
-                fsck.f2fs -fp "$device"
-                resize.f2fs "$device" 
-            fi
-            ;;
-    esac
+    OIFS=$IFS;
+    IFS=,;
+    for option in $options; do
+        case $option in
+            x-nixos.autoresize*)
+                if [ "$fsType" = ext2 -o "$fsType" = ext3 -o "$fsType" = ext4 ]; then
+                    echo "resizing $device..."
+                    e2fsck -fp "$device"
+                    resize2fs "$device"
+                elif [ "$fsType" = f2fs ]; then
+                    echo "resizing $device..."
+                    fsck.f2fs -fp "$device"
+                    resize.f2fs "$device"
+                fi
+                ;;
+            x-nixos.lukstarget*)
+                target=${option#x-nixos.lukstarget=}
+
+                cryptsetup luksOpen $device $target
+                device=/dev/mapper/$target
+                ;;
+        esac
+    done
+    IFS=$OIFS
+
+    echo "$device /mnt-root$mountPoint $fsType $optionsFiltered" >> /etc/fstab
 
     # Create backing directories for unionfs-fuse.
     if [ "$fsType" = unionfs-fuse ]; then
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index c8ea1401528c..6670bdcc7759 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -525,18 +525,35 @@ in
       };
 
     fileSystems = mkOption {
-      options.neededForBoot = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          If set, this file system will be mounted in the initial
-          ramdisk.  By default, this applies to the root file system
-          and to the file system containing
-          <filename>/nix/store</filename>.
-        '';
-      };
+      type = types.loaOf (types.submodule (
+        { config
+        , ...
+        }:
+        {
+          options = {
+            luksTarget = mkOption {
+              default = null;
+              type = types.nullOr types.string;
+              description = ''
+              '';
+            };
+
+            neededForBoot = mkOption {
+              default = false;
+              type = types.bool;
+              description = ''
+                If set, this file system will be mounted in the initial
+                ramdisk.  By default, this applies to the root file system
+                and to the file system containing
+                <filename>/nix/store</filename>.
+              '';
+            };
+          };
+
+          config.options = mkIf (config.luksTarget != null) [ "x-nixos.lukstarget=${config.luksTarget}"];
+        }
+      ));
     };
-
   };
 
   config = mkIf (!config.boot.isContainer) {
@@ -561,5 +578,6 @@ in
 
     boot.initrd.supportedFilesystems = map (fs: fs.fsType) fileSystems;
 
+    boot.initrd.luks.forceLuksSupportInInitrd = mkIf (lib.any (fs: fs.luksTarget != null) fileSystems) true;
   };
 }
