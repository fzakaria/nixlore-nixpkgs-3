From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: initrd/luks: fix detection of devices by UUID
Date: Thu, 11 Oct 2018 20:30:01 +0000
Message-ID: <48229.patch.76977590faed@nixpkgs.nixlore.dev>
In-Reply-To: <48229@nixpkgs.nixlore.dev>
References: <48229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48229/commits/76977590faed8e57c8e7d43769e20a4cde3daa14
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 1b153f2132bb..018e7b2e7f89 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -17,7 +17,7 @@ let
             return 0
         else
             local uuid=$(echo -n $target | sed -e 's,UUID=\(.*\),\1,g')
-            local dev=$(blkid --uuid $uuid)
+            blkid --uuid $uuid >/dev/null
             return $?
         fi
     }
