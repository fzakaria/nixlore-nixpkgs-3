From: "ylwghst" <ylwghst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to run Grub2 on Apple Mac machines
Date: Wed, 25 Oct 2017 14:45:05 +0000
Message-ID: <30795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30795
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Grub 2 doesn't run after it's built on Mac.
I wasn't able to run grub2 on my Apple MacBook Mid 2010.

After successful fresh NixOS install using nixos-install with only grub2 boot loader declared in configuration.nix there is no boot option to select partition with grub2 installed after reboot while holding option key. Grub2 files are present in /boot but the default apple bootloader can't run grubx64.efi. I'm not able to get in NixOS.

I can still use thee systemd-boot which works properly. If I declare only systemd-boot before the nixos-install process then successfully build, systemd-boot partition will be visible in default apple bootloader menu. I can select it and boot into systemd-bootloader and then into NixOS.

If decide to try install grub2 again from already running NixOS by changing the configuration.nix where I remove systemd-bootloader and declare only grub2 it will properly install all grub2 files in to /boot. After build systemd-boot files will remain in /boot too. The machine will still show a nixos boot partition in the default apple bootloader and I'm able to select it however it will run systemd-boot, not grub2.

NVRAM EFI variables (efibootmgr) are always properly changed during the build process. As I was experimenting the order or any other settings of boot nums doesn't really have any effect on Apple Mac machines. The Mac will always boot first the apple default firmware bootloader which has its own partition. User can then select which partition wants to boot. A partition with OS X or partition with another efi bootloader installed.

### Why Grub2 doesn't run?

Mac completely ignores how EFI system variables are set (boot order).

Mac is starting .efi from this location

`/boot/EFI/BOOT/BOOTX64.efi`

The Grub2 is installed only into

```/boot/EFI/grub/grubx64.efi```

If I copy grubx64.efi into /boot/EFI/BOOT/ and change it's name then It will properly load grub2 after I select the partition from apple default bootloader

```sudo cp /boot/EFI/grub/grubx64.efi /boot/EFI/BOOT/BOOTX64.efi```

with all it's files and configurations located in

```/boot/grub```

### How can I get Grub2 work? How should I build it?

On Mac platform it's necessary to include this in your configuration.nix:

```boot.loader.grub.efiInstallAsRemovable = true;```

> If you turn this feature on, GRUB will install itself in a special location within efiSysMountPoint (namely EFI/boot/boot$arch.efi) which the firmwares are hardcoded to try first, regardless of NVRAM EFI variables.

Sample configuration:

 ```
boot.loader.grub = {
     enable = true;
     efiSupport = true;
     efiInstallAsRemovable = true;
     device = "yourbootdevicehere";
  }; 
 ```

**Have you experienced same problem while installing grub2 on Mac?
Please leave a commnet.**

### Steps to reproduce on Apple Mac

1. Run NixOS live-cd
1. Declare grub2 boot loader in configuration.nix
2. Build with nixos-install
3. Try boot into new installation.

or

1. Run NixOS live-cd
1. Declare systemd boot loader in configuration.nix
2. Build with nixos-install
3. Boot into new nixos-installation
4. Remove systemd-boot from configuration.nix
5. Declare grub2-bootloader instead.
6. Build with nixos-rebuild
7. Try boot into grub2

## Technical details

* System: 17.09.1813.bf3dbc2b38 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1813.bf3dbc2b38"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30795
