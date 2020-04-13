From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: test full disk encryption with both luks formats
Date: Mon, 13 Apr 2020 13:59:10 +0000
Message-ID: <85154.patch.09f39b36e8ac@nixpkgs.nixlore.dev>
In-Reply-To: <85154@nixpkgs.nixlore.dev>
References: <85154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85154/commits/09f39b36e8ac5bebfd33e8b70c9832f312e1dc99
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 101 +++++++++++++++++++++-----------------
 1 file changed, 55 insertions(+), 46 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 3268a16967d7..1c4f32d351bf 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -516,6 +516,55 @@ let
       '';
     };
 
+    # Full disk encryption (root, kernel and initrd encrypted) using GRUB, GPT/UEFI,
+    # LVM-on-LUKS and a keyfile in initrd.secrets to enter the passphrase once
+    makeFullDiskEncryption = name: luksFormatOpts: makeInstallerTest name {
+      createPartitions = ''
+        machine.succeed(
+            "flock /dev/vda parted --script /dev/vda -- mklabel gpt"
+            + " mkpart ESP fat32 1M 100MiB"  # /boot/efi
+            + " set 1 boot on"
+            + " mkpart primary ext2 1024MiB -1MiB",  # LUKS
+            "udevadm settle",
+            "modprobe dm_mod dm_crypt",
+            "dd if=/dev/random of=luks.key bs=256 count=1",
+            "echo -n supersecret | cryptsetup luksFormat -q --pbkdf-force-iterations 1000 ${luksFormatOpts} /dev/vda2 -",
+            "echo -n supersecret | cryptsetup luksAddKey -q --pbkdf-force-iterations 1000 --key-file - /dev/vda2 luks.key",
+            "echo -n supersecret | cryptsetup luksOpen --key-file - /dev/vda2 crypt",
+            "pvcreate /dev/mapper/crypt",
+            "vgcreate crypt /dev/mapper/crypt",
+            "lvcreate -L 100M -n swap crypt",
+            "lvcreate -l '100%FREE' -n nixos crypt",
+            "mkfs.vfat -n efi /dev/vda1",
+            "mkfs.ext4 -L nixos /dev/crypt/nixos",
+            "mkswap -L swap /dev/crypt/swap",
+            "mount LABEL=nixos /mnt",
+            "mkdir -p /mnt/{etc/nixos,boot/efi}",
+            "mount LABEL=efi /mnt/boot/efi",
+            "swapon -L swap",
+            "mv luks.key /mnt/etc/nixos/"
+        )
+      '';
+      bootLoader = "grub";
+      grubUseEfi = true;
+      extraConfig = ''
+        boot.loader.grub.enableCryptodisk = true;
+        boot.loader.efi.efiSysMountPoint = "/boot/efi";
+
+        boot.initrd.secrets."/luks.key" = ./luks.key;
+        boot.initrd.luks.devices.crypt =
+          { device  = "/dev/vda2";
+            keyFile = "/luks.key";
+          };
+      '';
+      enableOCR = true;
+      preBootCommands = ''
+        machine.start()
+        machine.wait_for_text("Enter passphrase for")
+        machine.send_chars("supersecret\n")
+      '';
+    };
+
   # The (almost) simplest partitioning scheme: a swap partition and
   # one big filesystem partition.
   simple-test-config = {
@@ -719,7 +768,7 @@ in {
   };
 
   # Boot off an encrypted root partition with the default LUKS header format
-  luksroot = makeLuksRootTest "luksroot-format1" "";
+  luksroot = makeLuksRootTest "luksroot-default" "";
 
   # Boot off an encrypted root partition with LUKS1 format
   luksroot-format1 = makeLuksRootTest "luksroot-format1" "--type=LUKS1";
@@ -769,52 +818,12 @@ in {
 
   # Full disk encryption (root, kernel and initrd encrypted) using GRUB, GPT/UEFI,
   # LVM-on-LUKS and a keyfile in initrd.secrets to enter the passphrase once
-  fullDiskEncryption = makeInstallerTest "fullDiskEncryption" {
-    createPartitions = ''
-      machine.succeed(
-          "flock /dev/vda parted --script /dev/vda -- mklabel gpt"
-          + " mkpart ESP fat32 1M 100MiB"  # /boot/efi
-          + " set 1 boot on"
-          + " mkpart primary ext2 1024MiB -1MiB",  # LUKS
-          "udevadm settle",
-          "modprobe dm_mod dm_crypt",
-          "dd if=/dev/random of=luks.key bs=256 count=1",
-          "echo -n supersecret | cryptsetup luksFormat -q --pbkdf-force-iterations 1000 --type luks1 /dev/vda2 -",
-          "echo -n supersecret | cryptsetup luksAddKey -q --pbkdf-force-iterations 1000 --key-file - /dev/vda2 luks.key",
-          "echo -n supersecret | cryptsetup luksOpen --key-file - /dev/vda2 crypt",
-          "pvcreate /dev/mapper/crypt",
-          "vgcreate crypt /dev/mapper/crypt",
-          "lvcreate -L 100M -n swap crypt",
-          "lvcreate -l '100%FREE' -n nixos crypt",
-          "mkfs.vfat -n efi /dev/vda1",
-          "mkfs.ext4 -L nixos /dev/crypt/nixos",
-          "mkswap -L swap /dev/crypt/swap",
-          "mount LABEL=nixos /mnt",
-          "mkdir -p /mnt/{etc/nixos,boot/efi}",
-          "mount LABEL=efi /mnt/boot/efi",
-          "swapon -L swap",
-          "mv luks.key /mnt/etc/nixos/"
-      )
-    '';
-    bootLoader = "grub";
-    grubUseEfi = true;
-    extraConfig = ''
-      boot.loader.grub.enableCryptodisk = true;
-      boot.loader.efi.efiSysMountPoint = "/boot/efi";
+  fullDiskEncryption = makeFullDiskEncryption "fullDiskEncryption" "--type LUKS1";
 
-      boot.initrd.secrets."/luks.key" = ./luks.key;
-      boot.initrd.luks.devices.crypt =
-        { device  = "/dev/vda2";
-          keyFile = "/luks.key";
-        };
-    '';
-    enableOCR = true;
-    preBootCommands = ''
-      machine.start()
-      machine.wait_for_text("Enter passphrase for")
-      machine.send_chars("supersecret\n")
-    '';
-  };
+  # Boot off a fully encrypted disk with LUKS2 format
+  # As of 2023 and GRUB 2.12~rc1 only partial LUKS2 support is implemented
+  # which requires forcing PBKDF2 instead of Argon2i
+  fullDiskEncryptionFormat2 = makeFullDiskEncryption "fullDiskEncryptionFormat2" "--type=LUKS2 --pbkdf pbkdf2";
 
   swraid = makeInstallerTest "swraid" {
     createPartitions = ''
