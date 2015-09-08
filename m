From: "Artjom Vejsel" <akawolf0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage-1-init: add support for possibility of specify a name of squashfs image
Date: Tue, 08 Sep 2015 11:10:00 +0000
Message-ID: <9722.patch.9637c9c1941c@nixpkgs.nixlore.dev>
In-Reply-To: <9722@nixpkgs.nixlore.dev>
References: <9722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9722/commits/9637c9c1941ccae05bea8b3ca5ca1a8fc68037dd
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 480bbfa2b07b..c9e0b8c2c84e 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -108,6 +108,10 @@ for o in $(cat /proc/cmdline); do
         boot.panic_on_fail|stage1panic=1)
             panicOnFail=1
             ;;
+        boot.iso=*)
+            set -- $(IFS==; echo $o)
+            isoImage=$2
+            ;;
         root=*)
             # If a root device is specified on the kernel command
             # line, make it available through the symlink /dev/root.
@@ -329,9 +333,16 @@ while read -u 3 mountPoint; do
     # !!! Really quick hack to support bind mounts, i.e., where the
     # "device" should be taken relative to /mnt-root, not /.  Assume
     # that every device that starts with / but doesn't start with /dev
-    # is a bind mount.
+    # is a bind mount. Also handle the different names of squashfs image.
     pseudoDevice=
     case $device in
+        /iso/nix-store.squashfs)
+            if test -n "$isoImage"; then
+                device=/mnt-root/iso/$isoImage
+            else
+                device=/mnt-root$device
+            fi
+            ;;
         /dev/*)
             ;;
         //*)
