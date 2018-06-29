From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/installer: Fix grub2 pkgs in VM deps
Date: Fri, 29 Jun 2018 23:27:11 +0000
Message-ID: <42793.patch.6bc82f3f83c8@nixpkgs.nixlore.dev>
In-Reply-To: <42793@nixpkgs.nixlore.dev>
References: <42793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42793/commits/6bc82f3f83c8a847093810eaa719194eca4f3637
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have networking access within the test VMs, so with the change
to default to grub2_light we now no longer simply add pkgs.grub2 and
pkgs.grub2_efi to the closure, because the grub NixOS module overrides
it like this (simplified):

  grubReal = pkgs.grub2_light.override { zfsSupport = ...; };
  grubEfi = grubReal.override { efiSupport = ...; };

So if we'd simply use [ pkgs.grub2_light pkgs.grub2_efi ] we would end
up with the wrong derivation in EFI tests because pkgs.grub2_efi is
actually an override of grub2 *with* ZFS but the actual installer test
would use grub2 *without* ZFS and thus will try to rebuild grub.

Tested against all the installer NixOS tests and all of them still
succeed except the grub1 test (which already failed prior to the
previous change).

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/tests/installer.nix | 47 ++++++++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 20 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 92f400937b97..6e78f2e2f17c 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -192,7 +192,8 @@ let
     { createPartitions, preBootCommands ? "", extraConfig ? ""
     , extraInstallerConfig ? {}
     , bootLoader ? "grub" # either "grub" or "systemd-boot"
-    , grubVersion ? 2, grubDevice ? "/dev/vda", grubIdentifier ? "uuid", grubUseEfi ? false
+    , grubVersion ? 2, grubDevice ? "/dev/vda", grubIdentifier ? "uuid"
+    , grubUseEfi ? false, grubUseZfs ? false
     , enableOCR ? false, meta ? {}
     }:
     makeTest {
@@ -232,25 +233,29 @@ let
 
             # The test cannot access the network, so any packages we
             # need must be included in the VM.
-            system.extraDependencies = with pkgs;
-              [ sudo
-                libxml2.bin
-                libxslt.bin
-                docbook5
-                docbook5_xsl
-                unionfs-fuse
-                ntp
-                nixos-artwork.wallpapers.gnome-dark
-                perlPackages.XMLLibXML
-                perlPackages.ListCompare
-                xorg.lndir
-
-                # add curl so that rather than seeing the test attempt to download
-                # curl's tarball, we see what it's trying to download
-                curl
-              ]
-              ++ optional (bootLoader == "grub" && grubVersion == 1) pkgs.grub
-              ++ optionals (bootLoader == "grub" && grubVersion == 2) [ pkgs.grub2 pkgs.grub2_efi ];
+            system.extraDependencies = let
+              # This is because the EFI version of grub overrides the base
+              # version of GRUB 2, so we can't just use pkgs.grub2_efi here.
+              grub2 = pkgs.grub2_light.override { zfsSupport = grubUseZfs; };
+              grub2Efi = grub2.override { efiSupport = grubUseEfi; };
+            in with pkgs; [
+              sudo
+              libxml2.bin
+              libxslt.bin
+              docbook5
+              docbook5_xsl
+              unionfs-fuse
+              ntp
+              nixos-artwork.wallpapers.gnome-dark
+              perlPackages.XMLLibXML
+              perlPackages.ListCompare
+              xorg.lndir
+
+              # add curl so that rather than seeing the test attempt to download
+              # curl's tarball, we see what it's trying to download
+              curl
+            ] ++ optional (bootLoader == "grub" && grubVersion == 1) pkgs.grub
+              ++ optionals (bootLoader == "grub" && grubVersion == 2) [ grub2 grub2Efi ];
 
             services.udisks2.enable = mkDefault false;
 
@@ -417,6 +422,8 @@ in {
               "udevadm settle"
           );
         '';
+
+      grubUseZfs = true;
     };
 
   # Create two physical LVM partitions combined into one volume group
