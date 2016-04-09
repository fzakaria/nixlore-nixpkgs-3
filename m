From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild build-vm-with-bootloader fails
Date: Sat, 09 Apr 2016 19:47:53 +0000
Message-ID: <8666.c207843157@nixpkgs.nixlore.dev>
In-Reply-To: <8666@nixpkgs.nixlore.dev>
References: <8666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8666#issuecomment-207843157
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following change fixes the build for me but I don't really understand what's going on here (the second change is because sfdisk can only toggle the bootable flag on MBR disk layouts). Why is the script trying to build a EFI partition even if `cfg.useEFIBoot` is set to false. Also how do you use the end-result ?

``` diff
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 7dfbc38..58d34c6 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -128,8 +128,8 @@ let
             '';
           buildInputs = [ pkgs.utillinux ];
           QEMU_OPTS = if cfg.useEFIBoot
-                      then "-pflash $out/bios.bin -nographic -serial pty"
-                      else "-nographic -serial pty";
+                      then "-pflash $out/bios.bin -nographic"
+                      else "-nographic";
         }
         ''
           # Create a /boot EFI partition with 40M
@@ -140,7 +140,6 @@ let
           ${pkgs.gptfdisk}/sbin/sgdisk -A 2:set:2 /dev/vda
           ${pkgs.gptfdisk}/sbin/sgdisk -h 2 /dev/vda
           ${pkgs.gptfdisk}/sbin/sgdisk -C /dev/vda
-          ${pkgs.utillinux}/bin/sfdisk /dev/vda -A 2
           . /sys/class/block/vda2/uevent
           mknod /dev/vda2 b $MAJOR $MINOR
           . /sys/class/block/vda/uevent
```
