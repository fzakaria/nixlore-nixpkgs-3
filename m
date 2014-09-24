From: "Nikolay Amiantov" <nikoamia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stage-1: Use udevadm instead of blkid
Date: Wed, 24 Sep 2014 01:42:33 +0000
Message-ID: <4244.patch.ba31749458d8@nixpkgs.nixlore.dev>
In-Reply-To: <4244@nixpkgs.nixlore.dev>
References: <4244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4244/commits/ba31749458d8b6179768888aeb1194c3114ac902
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index beaad8d657d9..f14f105ef239 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -177,7 +177,7 @@ if test -e /sys/power/resume -a -e /sys/power/disk; then
             # https://bugs.launchpad.net/ubuntu/+source/pm-utils/+bug/923326/comments/1
             # When there are multiple swap devices, we can't know where will hibernate
             # image reside. We can check all of them for swsuspend blkid.
-            if [ "$(blkid -o value -s TYPE "$sd")" = "swsuspend" ]; then
+            if [ "$(udevadm info -q property "$sd" | sed -n 's/^ID_FS_TYPE=//p')" = "swsuspend" ]; then
                 resumeDev="$sd"
                 break
             fi
