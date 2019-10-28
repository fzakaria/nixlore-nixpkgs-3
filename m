From: "Sam Vervaeck" <vervaeck.sam@skynet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/system/boot: Add support for btrfs auto-resizing at boot
Date: Mon, 28 Oct 2019 06:58:54 +0000
Message-ID: <72143.patch.911b432a5997@nixpkgs.nixlore.dev>
In-Reply-To: <72143@nixpkgs.nixlore.dev>
References: <72143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72143/commits/911b432a5997128fb51058e005f443205305e9c9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 18 +++++++++++++++++-
 nixos/modules/tasks/filesystems.nix       |  6 +++---
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index f520bf54ad1b..f6b46d9d47e7 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -349,7 +349,12 @@ mountFS() {
             elif [ "$fsType" = f2fs ]; then
                 echo "resizing $device..."
                 fsck.f2fs -fp "$device"
-                resize.f2fs "$device" 
+                resize.f2fs "$device"
+            elif [ "$fsType" = btrfs ]; then
+                echo "resizing $device..."
+                local dev="$(basename "$device")"
+                local part="$(cat /sys/class/block/$dev/partition)"
+                growpart "$dev" "$part"
             fi
             ;;
     esac
@@ -378,6 +383,17 @@ mountFS() {
         [ -f "/mnt-root/etc/NIXOS_LUSTRATE" ] &&
         lustrateRoot "/mnt-root"
 
+    # Grow the btrfs file system.
+    # btrfs file systems must be resized after the file system is mounted
+    case $options in
+        *x-nixos-autoresize*)
+            if [ "$fsType" = btrfs ]; then
+                btrfs filesystem resize max "/mnt-root$mountPoint"
+            fi
+            ;;
+     esac
+
+
     true
 }
 
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 688c77cb22d1..3581533f996e 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -103,7 +103,7 @@ let
           If set, the filesystem is grown to its maximum size before
           being mounted. (This is typically the size of the containing
           partition.) This is currently only supported for ext2/3/4
-          filesystems that are mounted during early boot.
+          and btrfs filesystems that are mounted during early boot.
         '';
       };
 
@@ -209,7 +209,7 @@ in
 
     assertions = let
       ls = sep: concatMapStringsSep sep (x: x.mountPoint);
-      notAutoResizable = fs: fs.autoResize && !(hasPrefix "ext" fs.fsType || fs.fsType == "f2fs");
+      notAutoResizable = fs: fs.autoResize && !(hasPrefix "ext" fs.fsType || fs.fsType == "f2fs" || fs.fsType == "btrfs");
     in [
       { assertion = ! (fileSystems' ? cycle);
         message = "The ‘fileSystems’ option can't be topologically sorted: mountpoint dependency path ${ls " -> " fileSystems'.cycle} loops to ${ls ", " fileSystems'.loops}";
@@ -218,7 +218,7 @@ in
         message = let
           fs = head (filter notAutoResizable fileSystems);
         in
-          "Mountpoint '${fs.mountPoint}': 'autoResize = true' is not supported for 'fsType = \"${fs.fsType}\"':${if fs.fsType == "auto" then " fsType has to be explicitly set and" else ""} only the ext filesystems and f2fs support it.";
+          "Mountpoint '${fs.mountPoint}': 'autoResize = true' is not supported for 'fsType = \"${fs.fsType}\"':${if fs.fsType == "auto" then " fsType has to be explicitly set and" else ""} only the ext filesystems, btrfs and f2fs support it.";
       }
     ];
 
