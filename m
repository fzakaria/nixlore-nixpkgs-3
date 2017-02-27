From: "Rickard Nilsson" <rickynils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation/gcp: Use lib/make-disk-image for building Google Compute images
Date: Mon, 27 Feb 2017 09:57:12 +0000
Message-ID: <23233.patch.4aa4ad7d1ddd@nixpkgs.nixlore.dev>
In-Reply-To: <23233@nixpkgs.nixlore.dev>
References: <23233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23233/commits/4aa4ad7d1ddd8d32cd691f5c68cfcb10efd57e00
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/google-compute-image.nix   | 117 +++++-------------
 .../modules/virtualisation/google-options.nix |  16 +++
 2 files changed, 46 insertions(+), 87 deletions(-)
 create mode 100644 nixos/modules/virtualisation/google-options.nix

diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index 556454c6b5f8..03753b6af5d7 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -1,100 +1,43 @@
 { config, lib, pkgs, ... }:
 
 with lib;
-let
-  diskSize = "100G";
-in
-{
-  imports = [ ../profiles/headless.nix ../profiles/qemu-guest.nix ];
-
-  # https://cloud.google.com/compute/docs/tutorials/building-images
-  networking.firewall.enable = mkDefault false;
-
-  system.build.googleComputeImage =
-    pkgs.vmTools.runInLinuxVM (
-      pkgs.runCommand "google-compute-image"
-        { preVM =
-            ''
-              mkdir $out
-              diskImage=$out/$diskImageBase
-              truncate $diskImage --size ${diskSize}
-              mv closure xchg/
-            '';
-
-          postVM =
-            ''
-              PATH=$PATH:${pkgs.stdenv.lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
-              pushd $out
-              mv $diskImageBase disk.raw
-              tar -Szcf $diskImageBase.tar.gz disk.raw
-              rm $out/disk.raw
-              popd
-            '';
-          diskImageBase = "nixos-image-${config.system.nixosLabel}-${pkgs.stdenv.system}.raw";
-          buildInputs = [ pkgs.utillinux pkgs.perl ];
-          exportReferencesGraph =
-            [ "closure" config.system.build.toplevel ];
-        }
-        ''
-          # Create partition table
-          ${pkgs.parted}/sbin/parted /dev/vda mklabel msdos
-          ${pkgs.parted}/sbin/parted /dev/vda mkpart primary ext4 1 ${diskSize}
-          ${pkgs.parted}/sbin/parted /dev/vda print
-          . /sys/class/block/vda1/uevent
-          mknod /dev/vda1 b $MAJOR $MINOR
-
-          # Create an empty filesystem and mount it.
-          ${pkgs.e2fsprogs}/sbin/mkfs.ext4 -L nixos /dev/vda1
-          ${pkgs.e2fsprogs}/sbin/tune2fs -c 0 -i 0 /dev/vda1
-
-          mkdir /mnt
-          mount /dev/vda1 /mnt
 
-          # The initrd expects these directories to exist.
-          mkdir /mnt/dev /mnt/proc /mnt/sys
-
-          mount --bind /proc /mnt/proc
-          mount --bind /dev /mnt/dev
-          mount --bind /sys /mnt/sys
-
-          # Copy all paths in the closure to the filesystem.
-          storePaths=$(perl ${pkgs.pathsFromGraph} /tmp/xchg/closure)
-
-          mkdir -p /mnt/nix/store
-          echo "copying everything (will take a while)..."
-          cp -prd $storePaths /mnt/nix/store/
-
-          # Register the paths in the Nix database.
-          printRegistration=1 perl ${pkgs.pathsFromGraph} /tmp/xchg/closure | \
-              chroot /mnt ${config.nix.package.out}/bin/nix-store --load-db --option build-users-group ""
-
-          # Create the system profile to allow nixos-rebuild to work.
-          chroot /mnt ${config.nix.package.out}/bin/nix-env \
-              -p /nix/var/nix/profiles/system --set ${config.system.build.toplevel} \
-              --option build-users-group ""
+let
 
-          # `nixos-rebuild' requires an /etc/NIXOS.
-          mkdir -p /mnt/etc
-          touch /mnt/etc/NIXOS
+  diskImageBase = "nixos-image-${config.system.nixosLabel}-${pkgs.stdenv.system}";
 
-          # `switch-to-configuration' requires a /bin/sh
-          mkdir -p /mnt/bin
-          ln -s ${config.system.build.binsh}/bin/sh /mnt/bin/sh
+in {
+  imports = [
+    ../profiles/headless.nix
+    ../profiles/qemu-guest.nix
+    ./grow-partition.nix
+    ./google-options.nix
+  ];
 
-          # Install a configuration.nix.
-          mkdir -p /mnt/etc/nixos /mnt/boot/grub
-          cp ${./google-compute-config.nix} /mnt/etc/nixos/configuration.nix
+  # https://cloud.google.com/compute/docs/tutorials/building-images
+  networking.firewall.enable = mkDefault false;
 
-          # Generate the GRUB menu.
-          ln -s vda /dev/sda
-          chroot /mnt ${config.system.build.toplevel}/bin/switch-to-configuration boot
+  system.build.googleComputeImage = import ../../lib/make-disk-image.nix {
+    inherit config pkgs lib;
+    diskSize = config.gcp.computeImage.size;
+    partitioned = true;
+    installBootLoader = true;
+    postVM = ''
+      PATH=$PATH:${pkgs.stdenv.lib.makeBinPath [ pkgs.gnutar pkgs.gzip ]}
+      pushd $out
+      mv nixos.img disk.raw
+      tar -Szcf "${diskImageBase}.tar.gz" disk.raw
+      rm disk.raw
+      popd
+    '';
+  };
 
-          umount /mnt/proc /mnt/dev /mnt/sys
-          umount /mnt
-        ''
-    );
+  virtualisation.growPartition = true;
 
-  fileSystems."/".label = "nixos";
+  fileSystems."/" = {
+    device = "/dev/disk/by-label/nixos";
+    autoResize = true;
+  };
 
   boot.kernelParams = [ "console=ttyS0" "panic=1" "boot.panic_on_fail" ];
   boot.initrd.kernelModules = [ "virtio_scsi" ];
diff --git a/nixos/modules/virtualisation/google-options.nix b/nixos/modules/virtualisation/google-options.nix
new file mode 100644
index 000000000000..8ef678eab392
--- /dev/null
+++ b/nixos/modules/virtualisation/google-options.nix
@@ -0,0 +1,16 @@
+{ lib, ... }:
+
+with lib;
+
+{
+  options = {
+    gcp.computeImage.size = mkOption {
+      type = types.int;
+      default = 100*1024;
+      description = ''
+        The size of the disk image built by
+        <code>system.build.googleComputeImage</code>.
+      '';
+    };
+  };
+}
