From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Build qemu-vm without KVM. Require KVM only for execution of VM.
Date: Sat, 21 Feb 2015 13:45:31 +0000
Message-ID: <6498.patch.ffd0a7776ec6@nixpkgs.nixlore.dev>
In-Reply-To: <6498@nixpkgs.nixlore.dev>
References: <6498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6498/commits/ffd0a7776ec68013ee97d98e9351ec5f4dd9ac94
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 36 +++++++++++++-----------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index a5a133dfa5dc..5b183a3b49c3 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -43,19 +43,23 @@ let
       # Create a directory for exchanging data with the VM.
       mkdir -p $TMPDIR/xchg
 
-      ${if cfg.useBootLoader then ''
-        # Create a writable copy/snapshot of the boot disk
-        # A writable boot disk can be booted from automatically
-        ${pkgs.qemu_kvm}/bin/qemu-img create -f qcow2 -b ${bootDisk}/disk.img $TMPDIR/disk.img || exit 1
-
-        ${if cfg.useEFIBoot then ''
-          # VM needs a writable flash BIOS
-          cp ${bootDisk}/bios.bin $TMPDIR || exit 1
-          chmod 0644 $TMPDIR/bios.bin || exit 1
-        '' else ''
-        ''}
-      '' else ''
-      ''}
+      ${if cfg.useBootLoader
+        then ''
+          # Create a writable copy/snapshot of the boot disk
+          # A writable boot disk can be booted from automatically
+          ${pkgs.qemu_kvm}/bin/qemu-img create -f qcow2 -b ${bootDisk}/disk.img $TMPDIR/disk.img || exit 1
+
+          ${if cfg.useEFIBoot
+            then ''
+              # VM needs a writable flash BIOS
+              cp ${bootDisk}/bios.bin $TMPDIR || exit 1
+              chmod 0644 $TMPDIR/bios.bin || exit 1
+              ''
+            else ''
+              ''}
+          ''
+        else ''
+          ''}
 
       cd $TMPDIR
       idx=2
@@ -117,7 +121,7 @@ let
               mkdir $out
               diskImage=$out/disk.img
               bootFlash=$out/bios.bin
-              ${pkgs.qemu_kvm}/bin/qemu-img create -f qcow2 $diskImage "40M"
+              ${pkgs.qemu}/bin/qemu-img create -f qcow2 $diskImage "40M"
               ${if cfg.useEFIBoot then ''
                 cp ${pkgs.OVMF-CSM}/FV/OVMF.fd $bootFlash
                 chmod 0644 $bootFlash
@@ -126,8 +130,8 @@ let
             '';
           buildInputs = [ pkgs.utillinux ];
           QEMU_OPTS = if cfg.useEFIBoot
-                      then "-pflash $out/bios.bin -nographic -serial pty"
-                      else "-nographic -serial pty";
+                      then "-no-kvm -pflash $out/bios.bin -nographic -serial pty"
+                      else "-no-kvm -nographic -serial pty";
         }
         ''
           # Create a /boot EFI partition with 40M
