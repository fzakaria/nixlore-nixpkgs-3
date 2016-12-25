From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/88] libblockdev: Use lvm2 with thin provisioning
Date: Sun, 25 Dec 2016 06:10:13 +0000
Message-ID: <21403.patch.74adc1ee5fb9@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/74adc1ee5fb97457a47a175e0c1bf99be28fc090
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it probably doesn't make sense to include lvm2 with enabled thin
provisioning to the initrd it certainly makes sense for libblockdev and
in turn for nixpart.

It remains to be seen whether we'd need to add this to a generated NixOS
configuration once someone actually wants to use it with rootfs volumes
but for now this is enough to let libblockdev's LVM tests pass.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/libblockdev/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libblockdev/default.nix b/pkgs/development/libraries/libblockdev/default.nix
index 2fc45352fda9..317d07d6658f 100644
--- a/pkgs/development/libraries/libblockdev/default.nix
+++ b/pkgs/development/libraries/libblockdev/default.nix
@@ -17,7 +17,7 @@ let
     FATLABEL = "${dosfstools}/bin/fatlabel";
     FSCK_VFAT = "${dosfstools}/bin/fsck.vfat";
     LOSETUP = "${utillinux}/bin/losetup";
-    LVM = "${lvm2}/bin/lvm";
+    LVM = "${lvm2.override { enableThinProvisioning = true; }}/bin/lvm";
     MAKE_BCACHE = "${bcache-tools}/bin/make-bcache";
     MDADM = "${mdadm}/bin/mdadm";
     MKFS_BTRFS = "${btrfs-progs}/bin/mkfs.btrfs";
