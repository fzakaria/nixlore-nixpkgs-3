From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/qemu-vm-external-disk-image: make-disk-image -> repart
Date: Wed, 30 Dec 2026 01:36:04 +0000
Message-ID: <609232.patch.d8f6b8e24481@nixpkgs.nixlore.dev>
In-Reply-To: <609232@nixpkgs.nixlore.dev>
References: <609232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609232/commits/d8f6b8e24481c81ccf61a260263c48cde68187e6
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Image size 1.2GiB -> 500MiB
---
 nixos/tests/qemu-vm-external-disk-image.nix | 71 +++++++++++++++------
 1 file changed, 50 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/qemu-vm-external-disk-image.nix b/nixos/tests/qemu-vm-external-disk-image.nix
index 160ec1945140..10f24acd6054 100644
--- a/nixos/tests/qemu-vm-external-disk-image.nix
+++ b/nixos/tests/qemu-vm-external-disk-image.nix
@@ -8,9 +8,6 @@
 { lib, ... }:
 
 let
-  rootFslabel = "external";
-  rootFsDevice = "/dev/disk/by-label/${rootFslabel}";
-
   externalModule =
     {
       config,
@@ -19,23 +16,57 @@ let
       ...
     }:
     {
-      boot.loader.systemd-boot.enable = true;
+      imports = [
+        ../modules/image/repart.nix
+        # Keep this as small as possible
+        ../modules/profiles/minimal.nix
+      ];
 
       fileSystems = {
-        "/".device = rootFsDevice;
-        "/".fsType = "ext4";
+        "/" = {
+          device = "tmpfs";
+          fsType = "tmpfs";
+        };
+        "/nix/store" = {
+          device = "/dev/disk/by-partlabel/store";
+          fsType = "erofs";
+        };
       };
 
-      system.switch.enable = true;
-
-      system.build.diskImage = import ../lib/make-disk-image.nix {
-        inherit config lib pkgs;
-        label = rootFslabel;
-        partitionTableType = "efi";
-        format = "qcow2";
-        bootSize = "128M";
-        additionalSpace = "0M";
-        copyChannel = false;
+      image.repart = {
+        enable = true;
+        name = "image";
+        partitions = {
+          "esp" = {
+            contents =
+              let
+                efiArch = pkgs.stdenv.hostPlatform.efiArch;
+              in
+              {
+                "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
+                  "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
+
+                "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
+                  "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+              };
+            repartConfig = {
+              Type = "esp";
+              Format = "vfat";
+              SizeMinBytes = if config.nixpkgs.hostPlatform.isx86_64 then "64M" else "96M";
+            };
+          };
+          "store" = {
+            storePaths = [ config.system.build.toplevel ];
+            nixStorePrefix = "/";
+            repartConfig = {
+              Type = "linux-generic";
+              Format = config.fileSystems."/nix/store".fsType;
+              Label = "store";
+              Compression = "zstd";
+              Minimize = "best";
+            };
+          };
+        };
       };
     };
 in
@@ -46,9 +77,7 @@ in
 
   nodes.machine =
     {
-      config,
       lib,
-      pkgs,
       ...
     }:
     {
@@ -78,16 +107,16 @@ in
         "-f",
         "qcow2",
         "-b",
-        "${nodes.machine.system.build.diskImage}/nixos.qcow2",
+        "${nodes.machine.system.build.image}/${nodes.machine.image.filePath}",
         "-F",
-        "qcow2",
+        "raw",
         tmp_disk_image.name,
       ])
 
       # Set NIX_DISK_IMAGE so that the qemu script finds the right disk image.
       os.environ['NIX_DISK_IMAGE'] = tmp_disk_image.name
 
-      machine.succeed("findmnt --kernel --source ${rootFsDevice} --target /")
+      machine.succeed("findmnt --kernel --source /dev/disk/by-partlabel/store --target /nix/store")
 
       # Make sure systemd boot didn't clobber this
       machine.succeed("[ ! -e /homeless-shelter ]")
