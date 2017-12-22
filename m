From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/virtualbox: remove mknod /dev/vda1 call
Date: Fri, 22 Dec 2017 16:48:09 +0000
Message-ID: <32983.patch.0543dc77b17e@nixpkgs.nixlore.dev>
In-Reply-To: <32983@nixpkgs.nixlore.dev>
References: <32983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32983/commits/0543dc77b17ea26318e96f19bfb642856b52aa65
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With devtmpfs introduced in 0d27df280f7ed502bba65e2ea13469069f9b275a it is
created automatically.

See https://github.com/NixOS/nixpkgs/pull/32983#issuecomment-353703083
---
 nixos/tests/virtualbox.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index c519d7dae8be..5574293ba377 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -109,9 +109,6 @@ let
   } ''
     ${pkgs.parted}/sbin/parted --script /dev/vda mklabel msdos
     ${pkgs.parted}/sbin/parted --script /dev/vda -- mkpart primary ext2 1M -1s
-    . /sys/class/block/vda1/uevent
-    mknod /dev/vda1 b $MAJOR $MINOR
-
     ${pkgs.e2fsprogs}/sbin/mkfs.ext4 /dev/vda1
     ${pkgs.e2fsprogs}/sbin/tune2fs -c 0 -i 0 /dev/vda1
     mkdir /mnt
