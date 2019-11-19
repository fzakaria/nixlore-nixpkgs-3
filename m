From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/installer: support useEFIBoot
Date: Tue, 19 Nov 2019 16:39:08 +0000
Message-ID: <73768.patch.bdd37eea0ac0@nixpkgs.nixlore.dev>
In-Reply-To: <73768@nixpkgs.nixlore.dev>
References: <73768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73768/commits/bdd37eea0ac0126869211da04adebb557e75ff04
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py     | 35 +++++++++++------
 nixos/modules/virtualisation/qemu-vm.nix | 32 +++++++--------
 nixos/tests/installer.nix                | 50 +++++++++++++++---------
 3 files changed, 67 insertions(+), 50 deletions(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index fae7b9ab56a5..a4e524f50e99 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -241,20 +241,16 @@ class Machine:
         if "hda" in args:
             hda_path = os.path.abspath(args["hda"])
             if args.get("hdaInterface", "") == "scsi":
-                start_command += (
-                    "-drive id=hda,file="
-                    + hda_path
-                    + ",werror=report,if=none "
-                    + "-device scsi-hd,drive=hda "
-                )
+                hda_device_driver = "scsi-hd"
             else:
-                start_command += (
-                    "-drive file="
-                    + hda_path
-                    + ",if="
-                    + args["hdaInterface"]
-                    + ",werror=report "
-                )
+                hda_device_driver = "virtio-blk-pci"
+
+            start_command += "-drive id=hda,file={},if=none,werror=report ".format(
+                hda_path
+            )
+            start_command += "-device {},drive=hda,bootindex=0 ".format(
+                hda_device_driver
+            )
 
         if "cdrom" in args:
             start_command += "-cdrom " + args["cdrom"] + " "
@@ -267,9 +263,22 @@ class Machine:
                 + ",if=none,readonly "
                 + "-device usb-storage,drive=usbdisk "
             )
+
         if "bios" in args:
             start_command += "-bios " + args["bios"] + " "
 
+        if "efiFirmware" in args:
+            efi_firmware_path = os.path.abspath(args["efiFirmware"])
+            start_command += "-drive if=pflash,format=raw,readonly,file={} ".format(
+                efi_firmware_path
+            )
+
+        if "efiVars" in args:
+            efi_vars_path = os.path.abspath(args["efiVars"])
+            start_command += "-drive if=pflash,format=raw,file={} ".format(
+                efi_vars_path
+            )
+
         start_command += args.get("qemuFlags", "")
 
         return start_command
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index e313d2b411bb..b5b260c5fefd 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -86,6 +86,16 @@ let
             ${toString config.virtualisation.diskSize}M || exit 1
       fi
 
+      ${if cfg.useEFIBoot then ''
+        EFI_FIRMWARE=$(readlink -f efi_firmware.bin)
+        EFI_VARS=$(readlink -f efi_vars.bin)
+        cp ${pkgs.OVMF.fd}/FV/OVMF_CODE.fd $EFI_FIRMWARE || exit 1
+        chmod 0444 $EFI_FIRMWARE || exit 1
+        cp ${pkgs.OVMF.fd}/FV/OVMF_VARS.fd $EFI_VARS || exit 1
+        chmod 0644 $EFI_VARS || exit 1
+      '' else ''
+      ''}
+
       # Create a directory for storing temporary data of the running VM.
       if [ -z "$TMPDIR" -o -z "$USE_TMPDIR" ]; then
           TMPDIR=$(mktemp -d nix-vm.XXXXXXXXXX --tmpdir)
@@ -98,13 +108,6 @@ let
         # Create a writable copy/snapshot of the boot disk.
         # A writable boot disk can be booted from automatically.
         ${qemu}/bin/qemu-img create -f qcow2 -b ${bootDisk}/disk.img $TMPDIR/disk.img || exit 1
-
-        ${if cfg.useEFIBoot then ''
-          # VM needs a writable flash BIOS.
-          cp ${bootDisk}/bios.bin $TMPDIR || exit 1
-          chmod 0644 $TMPDIR/bios.bin || exit 1
-        '' else ''
-        ''}
       '' else ''
       ''}
 
@@ -147,18 +150,11 @@ let
             ''
               mkdir $out
               diskImage=$out/disk.img
-              bootFlash=$out/bios.bin
               ${qemu}/bin/qemu-img create -f qcow2 $diskImage "40M"
-              ${if cfg.useEFIBoot then ''
-                cp ${pkgs.OVMF-CSM.fd}/FV/OVMF.fd $bootFlash
-                chmod 0644 $bootFlash
-              '' else ''
-              ''}
             '';
+
           buildInputs = [ pkgs.utillinux ];
-          QEMU_OPTS = if cfg.useEFIBoot
-                      then "-pflash $out/bios.bin -nographic -serial pty"
-                      else "-nographic -serial pty";
+          QEMU_OPTS = "-nographic -serial pty";
         }
         ''
           # Create a /boot EFI partition with 40M and arbitrary but fixed GUIDs for reproducibility
@@ -428,7 +424,6 @@ in
           ''
             If enabled, the virtual machine will provide a EFI boot
             manager.
-            useEFIBoot is ignored if useBootLoader == false.
           '';
       };
 
@@ -510,7 +505,8 @@ in
         ''-append "$(cat ${config.system.build.toplevel}/kernel-params) init=${config.system.build.toplevel}/init regInfo=${regInfo}/registration ${consoles} $QEMU_KERNEL_PARAMS"''
       ])
       (mkIf cfg.useEFIBoot [
-        "-pflash $TMPDIR/bios.bin"
+        "-drive if=pflash,format=raw,readonly,file=$EFI_FIRMWARE"
+        "-drive if=pflash,format=raw,file=$EFI_VARS"
       ])
       (mkIf (!cfg.graphics) [
         "-nographic"
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 81a72630c5aa..e5bd7ec8e817 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -8,9 +8,13 @@ with pkgs.lib;
 let
 
   # The configuration to install.
-  makeConfig = { bootLoader, grubVersion, grubDevice, grubIdentifier, grubUseEfi
-               , extraConfig, forceGrubReinstallCount ? 0
+  makeConfig = { bootLoader, extraConfig, extraInstallerConfig
+               # grub-specific
+               , grubVersion, grubDevice, grubIdentifier, grubUseEfi, forceGrubReinstallCount ? 0
                }:
+    let
+      installerUseEFIBoot = attrByPath ["virtualisation" "useEFIBoot"] false extraInstallerConfig;
+    in
     pkgs.writeText "configuration.nix" ''
       { config, lib, pkgs, modulesPath, ... }:
 
@@ -62,15 +66,19 @@ let
   # disk, and then reboot from the hard disk.  It's parameterized with
   # a test script fragment `createPartitions', which must create
   # partitions and filesystems.
-  testScriptFun = { bootLoader, createPartitions, grubVersion, grubDevice, grubUseEfi
-                  , grubIdentifier, preBootCommands, extraConfig
+  testScriptFun = { bootLoader, extraConfig, extraInstallerConfig
+                  , createPartitions, preBootCommands
+                  # test-specific
                   , testCloneConfig
+                  # grub-specific
+                  , grubVersion, grubDevice, grubUseEfi, grubIdentifier
                   }:
     let
 
-      iface = if grubVersion == 1 then "ide" else "virtio";
       isEfi = bootLoader == "systemd-boot" || (bootLoader == "grub" && grubUseEfi);
 
+      installerUseEFIBoot = attrByPath ["virtualisation" "useEFIBoot"] false extraInstallerConfig;
+
       makeMachineConfig = name: pkgs.writeText "machine-config.json" (builtins.toJSON ({
         inherit name;
         # FIXME don't duplicate the -enable-kvm etc. flags here yet again!
@@ -80,11 +88,12 @@ let
           (optionalString (system == "aarch64-linux") "-enable-kvm -machine virt,gic-version=host -cpu host ");
 
         hda = "vm-state-machine/machine.qcow2";
-        hdaInterface = iface;
-      } // (optionalAttrs isEfi {
-        bios = if pkgs.stdenv.isAarch64
-          then "${pkgs.OVMF.fd}/FV/QEMU_EFI.fd"
-          else "${pkgs.OVMF.fd}/FV/OVMF.fd";
+        hdaInterface = if grubVersion == 1 then "ide" else "virtio";
+      } // (optionalAttrs (isEfi && !installerUseEFIBoot) {
+        bios = "${pkgs.OVMF.fd}/FV/OVMF.fd";
+      }) // (optionalAttrs (isEfi && installerUseEFIBoot) {
+        efiFirmware = "vm-state-machine/efi_firmware.bin";
+        efiVars = "vm-state-machine/efi_vars.bin";
       })));
 
     in if !isEfi && !(pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64) then
@@ -115,7 +124,7 @@ let
       machine.succeed("cat /mnt/etc/nixos/hardware-configuration.nix >&2")
 
       machine.copy_file_from_host(
-          "${ makeConfig { inherit bootLoader grubVersion grubDevice grubIdentifier grubUseEfi extraConfig; } }",
+          "${ makeConfig { inherit bootLoader grubVersion grubDevice grubIdentifier grubUseEfi extraConfig extraInstallerConfig; } }",
           "/mnt/etc/nixos/configuration.nix",
       )
 
@@ -168,7 +177,7 @@ let
 
       # We need a writable Nix store on next boot.
       machine.copy_file_from_host(
-          "${ makeConfig { inherit bootLoader grubVersion grubDevice grubIdentifier grubUseEfi extraConfig; forceGrubReinstallCount = 1; } }",
+          "${ makeConfig { inherit bootLoader grubVersion grubDevice grubIdentifier grubUseEfi extraConfig extraInstallerConfig; forceGrubReinstallCount = 1; } }",
           "/etc/nixos/configuration.nix",
       )
 
@@ -189,7 +198,7 @@ let
       ${preBootCommands}
       machine.wait_for_unit("multi-user.target")
       machine.copy_file_from_host(
-          "${ makeConfig { inherit bootLoader grubVersion grubDevice grubIdentifier grubUseEfi extraConfig; forceGrubReinstallCount = 2; } }",
+          "${ makeConfig { inherit bootLoader grubVersion grubDevice grubIdentifier grubUseEfi extraConfig extraInstallerConfig; forceGrubReinstallCount = 2; } }",
           "/etc/nixos/configuration.nix",
       )
       machine.succeed("nixos-rebuild boot >&2")
@@ -263,7 +272,7 @@ let
 
         # The configuration of the machine used to run "nixos-install".
         machine =
-          { pkgs, ... }:
+          { pkgs, config, ... }:
 
           { imports =
               [ ../modules/profiles/installation-device.nix
@@ -278,8 +287,11 @@ let
             # installer. This ensures the target disk (/dev/vda) is
             # the same during and after installation.
             virtualisation.emptyDiskImages = [ 512 ];
-            virtualisation.bootDevice =
-              if grubVersion == 1 then "/dev/sdb" else "/dev/vdb";
+            virtualisation.bootDevice = if config.virtualisation.useBootLoader
+              then (if grubVersion == 1 then "/dev/sdc" else "/dev/vdc")
+              else (if grubVersion == 1 then "/dev/sdb" else "/dev/vdb");
+
+            # FIXME why scsi when grubVersion==1, while testScriptFun uses ide in that case ?
             virtualisation.qemu.diskInterface =
               if grubVersion == 1 then "scsi" else "virtio";
 
@@ -323,8 +335,9 @@ let
       };
 
       testScript = testScriptFun {
-        inherit bootLoader createPartitions preBootCommands
-                grubVersion grubDevice grubIdentifier grubUseEfi extraConfig
+        inherit bootLoader extraConfig extraInstallerConfig
+                createPartitions preBootCommands
+                grubVersion grubDevice grubIdentifier grubUseEfi
                 testCloneConfig;
       };
     };
@@ -420,7 +433,6 @@ let
        testCloneConfig = true;
   };
 
-
 in {
 
   # !!! `parted mkpart' seems to silently create overlapping partitions.
