From: "Venkateswara Rao Mandela" <venkat.mandela@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests: installer: restructure simpleUefiGrub test data
Date: Sun, 19 Aug 2018 18:24:05 +0000
Message-ID: <45345.patch.b08400a4d2b8@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345/commits/b08400a4d2b81e0e680ce08f502c2d2b1c43367f
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 2db9d283f2bd..36206b199e73 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -321,17 +321,7 @@ let
        '';
    };
 
-in {
-
-  # !!! `parted mkpart' seems to silently create overlapping partitions.
-
-
-  # The (almost) simplest partitioning scheme: a swap partition and
-  # one big filesystem partition.
-  simple = makeInstallerTest "simple" simple-test-config;
-
-  # Simple GPT/UEFI configuration using systemd-boot with 3 partitions: ESP, swap & root filesystem
-  simpleUefiSystemdBoot = makeInstallerTest "simpleUefiSystemdBoot"
+  simple-uefi-grub-config =
     { createPartitions =
         ''
           $machine->succeed(
@@ -350,10 +340,20 @@ in {
               "mount LABEL=BOOT /mnt/boot",
           );
         '';
-        bootLoader = "systemd-boot";
+        bootLoader = "grub";
+        grubUseEfi = true;
     };
+in {
+
+  # !!! `parted mkpart' seems to silently create overlapping partitions.
+
+
+  # The (almost) simplest partitioning scheme: a swap partition and
+  # one big filesystem partition.
+  simple = makeInstallerTest "simple" simple-test-config;
 
-  simpleUefiGrub = makeInstallerTest "simpleUefiGrub"
+  # Simple GPT/UEFI configuration using systemd-boot with 3 partitions: ESP, swap & root filesystem
+  simpleUefiSystemdBoot = makeInstallerTest "simpleUefiSystemdBoot"
     { createPartitions =
         ''
           $machine->succeed(
@@ -372,10 +372,11 @@ in {
               "mount LABEL=BOOT /mnt/boot",
           );
         '';
-        bootLoader = "grub";
-        grubUseEfi = true;
+        bootLoader = "systemd-boot";
     };
 
+  simpleUefiGrub = makeInstallerTest "simpleUefiGrub" simple-uefi-grub-config;
+
   # Same as the previous, but now with a separate /boot partition.
   separateBoot = makeInstallerTest "separateBoot"
     { createPartitions =
