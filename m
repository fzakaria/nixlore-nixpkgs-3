From: "kisik21" <kisik21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/stage-1: fixed if-else block
Date: Mon, 18 Jun 2018 22:27:33 +0000
Message-ID: <42183.patch.0b9b7be5bfb8@nixpkgs.nixlore.dev>
In-Reply-To: <42183@nixpkgs.nixlore.dev>
References: <42183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42183/commits/0b9b7be5bfb85fc549146a36130cdd874a2381af
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 227ab4500025..f2084842db8c 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -336,7 +336,7 @@ mountFS() {
                 echo "resizing $device..."
                 e2fsck -fp "$device"
                 resize2fs "$device"
-            else [ "$fsType" = f2fs ]; then
+            elif [ "$fsType" = f2fs ]; then
                 echo "resizing $device..."
                 fsck.f2fs -fp "$device"
                 resize.f2fs "$device" 
