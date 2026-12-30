From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/systemd-repart: modernize
Date: Wed, 30 Dec 2026 00:43:24 +0000
Message-ID: <609220.patch.31ed04fe8cbe@nixpkgs.nixlore.dev>
In-Reply-To: <609220@nixpkgs.nixlore.dev>
References: <609220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609220/commits/31ed04fe8cbe6954789a8580a626f4ca6bd7996b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- makeTest -> runTest
- make-disk-image -> systemd-repart image builder
- Remove unnecessary code that doesn't affect the tests

Disk images now contain the Nix Store as compressed erofs images making
them much smaller. This improves the speed of the tests and reduces the
strain on Hydra. Image size ~1.4GiB -> ~600MiB.
---
 nixos/tests/all-tests.nix      |   2 +-
 nixos/tests/systemd-repart.nix | 568 +++++++++++++++++----------------
 2 files changed, 293 insertions(+), 277 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..2bf32d4c6a4c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1890,7 +1890,7 @@ in
   systemd-oomd = runTest ./systemd-oomd.nix;
   systemd-portabled = runTest ./systemd-portabled.nix;
   systemd-pstore = runTest ./systemd-pstore.nix;
-  systemd-repart = handleTest ./systemd-repart.nix { };
+  systemd-repart = import ./systemd-repart.nix { inherit runTest; };
   systemd-resolved = runTest ./systemd-resolved.nix;
   systemd-shutdown = runTest ./systemd-shutdown.nix;
   systemd-ssh-proxy = runTest ./systemd-ssh-proxy.nix;
diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
index 63d8177dc637..4b65d7189fa1 100644
--- a/nixos/tests/systemd-repart.nix
+++ b/nixos/tests/systemd-repart.nix
@@ -1,248 +1,267 @@
-{
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-}:
-
-with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
+{ runTest }:
 
 let
-  # A testScript fragment that prepares a disk with some empty, unpartitioned
-  # space. and uses it to boot the test with.
-  # Takes two arguments, `machine` from which the diskImage is extracted,
-  # as well an optional `sizeDiff` (defaulting to +32M), describing how should
-  # be resized.
-  useDiskImage =
-    {
-      machine,
-      sizeDiff ? "+32M",
-    }:
-    ''
-      import os
-      import shutil
-      import subprocess
-      import tempfile
-
-      tmp_disk_image = tempfile.NamedTemporaryFile()
-
-      shutil.copyfile("${machine.system.build.diskImage}/nixos.img", tmp_disk_image.name)
-
-      subprocess.run([
-        "${machine.virtualisation.qemu.package}/bin/qemu-img",
-        "resize",
-        "-f",
-        "raw",
-        tmp_disk_image.name,
-        "${sizeDiff}",
-      ])
-
-      # Set NIX_DISK_IMAGE so that the qemu script finds the right disk image.
-      os.environ['NIX_DISK_IMAGE'] = tmp_disk_image.name
-    '';
-
-  common =
+  # A testScript fragment to prepare the disk image.
+  useDiskImage = machine: ''
+    import os
+    import subprocess
+    import tempfile
+
+    tmp_disk_image = tempfile.NamedTemporaryFile()
+
+    subprocess.run([
+      "${machine.virtualisation.qemu.package}/bin/qemu-img",
+      "create",
+      "-f",
+      "qcow2",
+      "-b",
+      "${machine.system.build.image}/${machine.image.filePath}",
+      "-F",
+      "raw",
+      tmp_disk_image.name,
+    ])
+
+    # Set NIX_DISK_IMAGE so that the qemu script finds the right disk image.
+    os.environ['NIX_DISK_IMAGE'] = tmp_disk_image.name
+  '';
+
+  espPartition =
     {
       config,
-      pkgs,
       lib,
+      pkgs,
       ...
     }:
     {
-      virtualisation.useDefaultFilesystems = false;
+      image.repart.partitions."10-esp" = {
+        contents =
+          let
+            efiArch = pkgs.stdenv.hostPlatform.efiArch;
+          in
+          {
+            "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
+              "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
+
+            "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
+              "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+          };
+        repartConfig = {
+          Type = "esp";
+          Format = "vfat";
+          SizeMinBytes = "96M";
+        };
+      };
+    };
+
+  storePartition =
+    { config, lib, ... }:
+    {
+      image.repart.partitions."20-store" = {
+        storePaths = [ config.system.build.toplevel ];
+        nixStorePrefix = "/";
+        repartConfig = {
+          Type = "linux-generic";
+          Format = config.fileSystems."/nix/store".fsType;
+          Label = "store";
+          Minimize = "best";
+          Compression = "zstd";
+        };
+      };
+
+      virtualisation.fileSystems = {
+        "/nix/store" = lib.mkVMOverride {
+          device = "/dev/disk/by-partlabel/store";
+          fsType = "erofs";
+        };
+      };
+    };
+
+  rootPartition =
+    { config, ... }:
+    {
+      image.repart.partitions."30-root" = {
+        repartConfig = {
+          Type = "root";
+          Format = config.fileSystems."/".fsType;
+          Label = "root";
+          SizeMinBytes = "4M";
+          SizeMaxBytes = "4M";
+        };
+      };
+
       virtualisation.fileSystems = {
         "/" = {
-          device = "/dev/vda2";
+          device = "/dev/disk/by-partlabel/root";
           fsType = "ext4";
         };
       };
 
-      # systemd-repart operates on disks with a partition table. The qemu module,
-      # however, creates separate filesystem images without a partition table, so
-      # we have to create a disk image manually.
-      #
-      # This creates two partitions, an ESP available as /dev/vda1 and the root
-      # partition available as /dev/vda2.
-      system.build.diskImage = import ../lib/make-disk-image.nix {
-        inherit config pkgs lib;
-        # Use a raw format disk so that it can be resized before starting the
-        # test VM.
-        format = "raw";
-        # Keep the image as small as possible but leave some room for changes.
-        bootSize = "32M";
-        additionalSpace = "0M";
-        # GPT with an EFI System Partition is the typical use case for
-        # systemd-repart because it does not support MBR.
-        partitionTableType = "efi";
-        # We do not actually care much about the content of the partitions, so we
-        # do not need a bootloader installed.
-        installBootLoader = false;
-        # Improve determinism by not copying a channel.
-        copyChannel = false;
-      };
     };
+
+  common = {
+    imports = [
+      ../modules/image/repart.nix
+      espPartition
+      storePartition
+    ];
+
+    virtualisation.useDefaultFilesystems = false;
+
+    # systemd-repart operates on disks with a partition table. The qemu module,
+    # however, creates separate filesystem images without a partition table, so
+    # we have to create a disk image manually.
+    image.repart = {
+      enable = true;
+      name = "image";
+    };
+  };
 in
 {
-  basic = makeTest {
-    name = "systemd-repart";
-    meta.maintainers = with maintainers; [ nikstur ];
+  basic = runTest (
+    { lib, ... }: {
+      name = "systemd-repart";
+      meta.maintainers = with lib.maintainers; [ nikstur ];
+
+      nodes.machine = {
+        imports = [
+          common
+          rootPartition
+        ];
 
-    nodes.machine =
-      { config, pkgs, ... }:
-      {
-        imports = [ common ];
+        # Add some padding to the root partition so we can increase it
+        image.repart.partitions."30-root".repartConfig.PaddingMinBytes = "4M";
 
         boot.initrd.systemd.repart.enable = true;
         systemd.repart.partitions = {
           "10-root" = {
-            Type = "linux-generic";
+            Type = "root";
           };
         };
       };
 
-    testScript =
-      { nodes, ... }:
-      ''
-        ${useDiskImage { inherit (nodes) machine; }}
-
-        machine.start()
-        machine.wait_for_unit("multi-user.target")
-
-        machine.succeed("journalctl --boot --grep 'Growing existing partition 1.' --identifier systemd-repart")
-      '';
-  };
-
-  encrypt-tpm2 = makeTest {
-    name = "systemd-repart-encrypt-tpm2";
-    meta.maintainers = with maintainers; [ flokli ];
-
-    nodes.machine =
-      {
-        config,
-        pkgs,
-        lib,
-        ...
-      }:
-      {
-        imports = [ common ];
-
-        boot.initrd.availableKernelModules = [ "dm_crypt" ];
-        boot.initrd.luks.devices = lib.mkVMOverride {
-          created-crypt = {
-            device = "/dev/disk/by-partlabel/created-crypt";
-            crypttabExtraOpts = [ "tpm2-device=auto" ];
-          };
-        };
-        boot.initrd.systemd.repart.enable = true;
-        boot.initrd.systemd.repart.extraArgs = [
-          "--tpm2-pcrs=7"
-        ];
-        systemd.repart.partitions = {
-          "10-root" = {
-            Type = "linux-generic";
+      testScript =
+        { nodes, ... }:
+        ''
+          ${useDiskImage nodes.machine}
+
+          machine.start()
+          machine.wait_for_unit("multi-user.target")
+
+          machine.succeed("journalctl --boot --grep 'Growing existing partition 2.' --identifier systemd-repart")
+        '';
+    }
+  );
+
+  encrypt-tpm2 = runTest (
+    { lib, ... }: {
+      name = "systemd-repart-encrypt-tpm2";
+      meta.maintainers = with lib.maintainers; [ flokli ];
+
+      nodes.machine =
+        {
+          lib,
+          ...
+        }:
+        {
+          imports = [
+            common
+            rootPartition
+          ];
+
+          # Add some padding to the root partition to put the new encrypted var partition into.
+          image.repart.partitions."30-root".repartConfig.PaddingMinBytes = "64M";
+
+          boot.initrd.luks.devices = lib.mkVMOverride {
+            created-crypt = {
+              device = "/dev/disk/by-partlabel/created-crypt";
+              crypttabExtraOpts = [ "tpm2-device=auto" ];
+            };
           };
-          "10-crypt" = {
-            Type = "var";
-            Label = "created-crypt";
-            Format = "ext4";
-            Encrypt = "tpm2";
+          boot.initrd.systemd.repart.enable = true;
+          systemd.repart.partitions = {
+            "10-crypt" = {
+              Type = "var";
+              Label = "created-crypt";
+              Format = "ext4";
+              Encrypt = "tpm2";
+              TPM2PCRs = "7";
+            };
           };
-        };
-        virtualisation.tpm.enable = true;
-        virtualisation.fileSystems = {
-          "/var" = {
-            device = "/dev/mapper/created-crypt";
-            fsType = "ext4";
+          virtualisation.tpm.enable = true;
+          virtualisation.fileSystems = {
+            "/var" = {
+              device = "/dev/mapper/created-crypt";
+              fsType = "ext4";
+            };
           };
         };
-      };
 
-    testScript =
-      { nodes, ... }:
-      ''
-        ${useDiskImage {
-          inherit (nodes) machine;
-          sizeDiff = "+100M";
-        }}
+      testScript =
+        { nodes, ... }:
+        ''
+          ${useDiskImage nodes.machine}
 
-        machine.start()
-        machine.wait_for_unit("multi-user.target")
+          machine.start()
+          machine.wait_for_unit("multi-user.target")
 
-        machine.succeed("journalctl --boot --grep 'Encrypting future partition 2' --identifier systemd-repart")
+          machine.succeed("journalctl --boot --grep 'Encrypting future partition 3' --identifier systemd-repart")
 
-        assert "/dev/mapper/created-crypt" in machine.succeed("mount")
-      '';
-  };
+          assert "/dev/mapper/created-crypt" in machine.succeed("mount")
+        '';
+    }
+  );
 
-  after-initrd = makeTest {
-    name = "systemd-repart-after-initrd";
-    meta.maintainers = with maintainers; [ nikstur ];
+  after-initrd = runTest (
+    { lib, ... }: {
+      name = "systemd-repart-after-initrd";
+      meta.maintainers = with lib.maintainers; [ nikstur ];
 
-    nodes.machine =
-      { config, pkgs, ... }:
-      {
-        imports = [ common ];
+      nodes.machine = {
+        imports = [
+          common
+          rootPartition
+        ];
+
+        # Add some padding to the root partition so we can increase it
+        image.repart.partitions."30-root".repartConfig.PaddingMinBytes = "4M";
 
         systemd.repart.enable = true;
         systemd.repart.partitions = {
           "10-root" = {
-            Type = "linux-generic";
+            Type = "root";
           };
         };
       };
 
-    testScript =
-      { nodes, ... }:
-      ''
-        ${useDiskImage { inherit (nodes) machine; }}
+      testScript =
+        { nodes, ... }:
+        ''
+          ${useDiskImage nodes.machine}
 
-        machine.start()
-        machine.wait_for_unit("multi-user.target")
+          machine.start()
+          machine.wait_for_unit("multi-user.target")
 
-        machine.succeed("journalctl --grep 'Growing existing partition 1.' --identifier systemd-repart")
-      '';
-  };
+          machine.succeed("journalctl --grep 'Growing existing partition 2.' --identifier systemd-repart")
+        '';
+    }
+  );
+
+  create-root = runTest (
+    { lib, ... }: {
+      name = "systemd-repart-create-root";
+      meta.maintainers = with lib.maintainers; [ nikstur ];
+
+      nodes.machine = {
+        imports = [ common ];
+
+        # Add some padding to the store to put the new root partition into.
+        image.repart.partitions."20-store".repartConfig.PaddingMinBytes = "32M";
 
-  create-root = makeTest {
-    name = "systemd-repart-create-root";
-    meta.maintainers = with maintainers; [ nikstur ];
-
-    nodes.machine =
-      {
-        config,
-        lib,
-        pkgs,
-        ...
-      }:
-      {
-        virtualisation.useDefaultFilesystems = false;
-        virtualisation.mountHostNixStore = false;
         virtualisation.fileSystems = {
           "/" = {
             device = "/dev/disk/by-partlabel/created-root";
             fsType = "ext4";
           };
-          "/nix/store" = {
-            device = "/dev/vda2";
-            fsType = "ext4";
-          };
-        };
-
-        # Create an image containing only the Nix store. This enables creating
-        # the root partition with systemd-repart and then successfully booting
-        # into a working system.
-        #
-        # This creates two partitions, an ESP available as /dev/vda1 and the Nix
-        # store available as /dev/vda2.
-        system.build.diskImage = import ../lib/make-disk-image.nix {
-          inherit config pkgs lib;
-          onlyNixStore = true;
-          format = "raw";
-          bootSize = "32M";
-          additionalSpace = "0M";
-          partitionTableType = "efi";
-          installBootLoader = false;
-          copyChannel = false;
         };
 
         boot.initrd.systemd.repart.enable = true;
@@ -256,44 +275,47 @@ in
         };
       };
 
-    testScript =
-      { nodes, ... }:
-      ''
-        ${useDiskImage { inherit (nodes) machine; }}
-
-        machine.start()
-        machine.wait_for_unit("multi-user.target")
-
-        machine.succeed("journalctl --boot --grep 'Adding new partition 2 to partition table.' --identifier systemd-repart")
-      '';
-  };
-
-  factory-reset = makeTest {
-    name = "systemd-repart-factory-reset";
-    meta.maintainers = with maintainers; [ willibutz ];
-
-    nodes.machine =
-      { pkgs, lib, ... }:
-      {
-        imports = [ common ];
-
-        virtualisation = {
-          useEFIBoot = true;
-          tpm.enable = true;
-          efi.OVMF = pkgs.OVMFFull;
-          useDefaultFilesystems = false;
-          fileSystems = {
-            "/state" = {
-              device = "/dev/mapper/state";
-              fsType = "ext4";
+      testScript =
+        { nodes, ... }:
+        ''
+          ${useDiskImage nodes.machine}
+
+          machine.start()
+          machine.wait_for_unit("multi-user.target")
+
+          machine.succeed("journalctl --boot --grep 'Adding new partition 2 to partition table.' --identifier systemd-repart")
+        '';
+    }
+  );
+
+  factory-reset = runTest (
+    { lib, ... }: {
+      name = "systemd-repart-factory-reset";
+      meta.maintainers = with lib.maintainers; [ willibutz ];
+
+      nodes.machine =
+        { lib, ... }:
+        {
+          imports = [
+            common
+            rootPartition
+          ];
+
+          # Add some padding to the store to put the new encrypted state partition into.
+          image.repart.partitions."30-root".repartConfig.PaddingMinBytes = "64M";
+
+          virtualisation = {
+            useEFIBoot = true;
+            tpm.enable = true;
+            fileSystems = {
+              "/state" = {
+                device = "/dev/mapper/state";
+                fsType = "ext4";
+              };
             };
           };
-        };
-
-        boot = {
-          loader.systemd-boot.enable = true;
 
-          initrd = {
+          boot.initrd = {
             systemd = {
               # avoids reaching cryptsetup.target before recreation of the
               # "state" volume completed, during the factory reset and tries to
@@ -304,12 +326,7 @@ in
               services.systemd-factory-reset-complete.before = [
                 "systemd-cryptsetup@state.service"
               ];
-              repart = {
-                enable = true;
-                extraArgs = [
-                  "--tpm2-pcrs=platform-code"
-                ];
-              };
+              repart.enable = true;
             };
             luks.devices = lib.mkVMOverride {
               state = {
@@ -318,58 +335,57 @@ in
               };
             };
           };
-        };
 
-        systemd.repart.partitions = {
-          "10-esp".Type = "esp";
-          "20-root".Type = "linux-generic";
-          "30-state" = {
-            Type = "linux-generic";
-            Label = "state";
-            Format = "ext4";
-            Encrypt = "tpm2";
-            SizeMinBytes = "64M";
-            SizeMaxBytes = "64M";
-            FactoryReset = true;
+          systemd.repart.partitions = {
+            "10-esp".Type = "esp";
+            "20-root".Type = "root";
+            "30-store".Type = "linux-generic";
+            "40-state" = {
+              Type = "linux-generic";
+              Label = "state";
+              Format = "ext4";
+              Encrypt = "tpm2";
+              TPM2PCRs = "platform-code";
+              SizeMinBytes = "64M";
+              SizeMaxBytes = "64M";
+              FactoryReset = true;
+            };
           };
-        };
 
-        # doesn't actually reboot through the service because otherwise the test
-        # instrumentation becomes very unreliable, instead uses machine.reboot()
-        systemd.services.systemd-factory-reset-reboot.enable = false;
-      };
+          # doesn't actually reboot through the service because otherwise the test
+          # instrumentation becomes very unreliable, instead uses machine.reboot()
+          systemd.services.systemd-factory-reset-reboot.enable = false;
+        };
 
-    testScript =
-      { nodes, ... }:
-      # python
-      ''
-        ${useDiskImage {
-          inherit (nodes) machine;
-          sizeDiff = "+64M";
-        }}
+      testScript =
+        { nodes, ... }:
+        # python
+        ''
+          ${useDiskImage nodes.machine}
 
-        machine.start(allow_reboot=True)
-        machine.wait_for_unit("default.target")
+          machine.start(allow_reboot=True)
+          machine.wait_for_unit("default.target")
 
-        first_uuid = machine.succeed("blkid -s UUID -o value /dev/disk/by-label/state")
+          first_uuid = machine.succeed("blkid -s UUID -o value /dev/disk/by-label/state")
 
-        machine.succeed("mountpoint /state")
-        machine.succeed("touch /state/foo")
+          machine.succeed("mountpoint /state")
+          machine.succeed("touch /state/foo")
 
-        with subtest("factory reset requested through target"):
-          machine.systemctl("start factory-reset.target")
+          with subtest("factory reset requested through target"):
+            machine.systemctl("start factory-reset.target")
 
-        # reboot manually to keep control over test vm
-        machine.reboot()
-        machine.wait_for_unit("default.target")
+          # reboot manually to keep control over test vm
+          machine.reboot()
+          machine.wait_for_unit("default.target")
 
-        with subtest("state partition recreated and empty after reset"):
-          second_uuid = machine.succeed("blkid -s UUID -o value /dev/disk/by-label/state")
-          t.assertNotEqual(first_uuid, second_uuid)
+          with subtest("state partition recreated and empty after reset"):
+            second_uuid = machine.succeed("blkid -s UUID -o value /dev/disk/by-label/state")
+            t.assertNotEqual(first_uuid, second_uuid)
 
-          machine.succeed("mountpoint /state")
-          machine.fail("test -e /state/foo")
-      '';
-  };
+            machine.succeed("mountpoint /state")
+            machine.fail("test -e /state/foo")
+        '';
+    }
+  );
 
 }
