From: =?utf-8?q?Hajo_M=C3=B6ller?= <dasjoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage-1: fix ZFS root mount
Date: Thu, 17 Sep 2015 22:50:57 +0000
Message-ID: <9905.patch.9c843c52df09@nixpkgs.nixlore.dev>
In-Reply-To: <9905@nixpkgs.nixlore.dev>
References: <9905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9905/commits/9c843c52df0993e5779c6f8dfd3b8313279ee013
X-GitHub-Login: dasjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #9904, although `stage-2-init.sh` still tries to remount `/` rw, then complains about not being able to do so.

Signed-off-by: Hajo Möller <dasjoe@gmail.com>
---
 nixos/modules/system/boot/stage-1-init.sh | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 480bbfa2b07b..68650a9c4da6 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -290,6 +290,13 @@ mountFS() {
         if [ -z "$fsType" ]; then fsType=auto; fi
     fi
 
+    if [ "$fsType" = zfs ]; then
+        echo "mounting $device on $mountPoint..."
+        mkdir -p "/mnt-root$mountPoint" || true
+        mount -t zfs -o zfsutil "$device" "/mnt-root$mountPoint"
+        return
+    fi
+    
     echo "$device /mnt-root$mountPoint $fsType $options" >> /etc/fstab
 
     checkFS "$device" "$fsType"
