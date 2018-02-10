From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/55] vms module: mkfs
Date: Sat, 10 Feb 2018 22:14:53 +0000
Message-ID: <34823.patch.7a5417aa449d@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/7a5417aa449d13303befba47f310c3f5eb1d66e0
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 455a9b40fbb4..4e507ab3cdeb 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -84,7 +84,33 @@ let
 
   extraConfig = name: {
     boot.loader.grub.enable = false;
+
     boot.initrd.kernelModules = [ "virtio" "virtio_pci" "virtio_net" "virtio_rng" "virtio_blk" "virtio_console" ];
+    boot.initrd.extraUtilsCommands =
+      ''
+        # Need mke2fs in the initrd
+        copy_bin_and_libs ${pkgs.e2fsprogs}/bin/mke2fs
+      '';
+    boot.initrd.postDeviceCommands =
+      ''
+        # Format the boot disk if need be
+        FSTYPE=$(blkid -o value -s TYPE /dev/vda || true)
+        if [ -z "$FSTYPE" ]; then
+          mke2fs -t ext4 /dev/vda
+        fi
+      '';
+    boot.initrd.postMountCommands =
+      ''
+        # Mark as being NixOS
+        mkdir -p $targetRoot/etc
+        touch $targetRoot/etc/NIXOS
+
+        # Fix perms on /tmp
+        # TODO: why is this actually required?
+        chmod 1777 $targetRoot/tmp
+
+        mkdir -p $targetRoot/boot
+      '';
 
     fileSystems = {
       "/".device = "/dev/vda";
