From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 18 Aug 2019 15:27:47 +0000
Message-ID: <63720.c522331183@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-522331183
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just made a pull request. Here's how to build a working config against it:

### Example Config

Replace UUIDs as appropriate.
```
{ pkgs, ... }:

{
  # Tell the host system that it can, and should, build for aarch64.
  nixpkgs = rec {
    crossSystem = (import <nixpkgs> {}).pkgsCross.aarch64-multiplatform.stdenv.targetPlatform;
    localSystem = crossSystem;
  };

  fileSystems = {
    "/" = {
      fsType = "ext4";
      device = "/dev/disk/by-uuid/67739d77-fe40-46af-8e49-6e6facb79a87";
    };
    "/boot" = {
      fsType = "vfat";
      device = "/dev/disk/by-uuid/5F19-927F";
    };
  };

  services.xserver = {
    enable = true;
    displayManager.slim.enable = true;
    desktopManager.xterm.enable = false;
    windowManager.i3.enable = true;
    videoDrivers = [ "fbdev" ];
  };

  hardware.enableRedistributableFirmware = true;

  users.users.exampleuser = {
    isNormalUser = true;
    password = "badpassword";
  };
  
  # For the ugly hack to run the activation script in the chroot'd host below. Remove after sd card is set up.
  environment.etc."binfmt.d/nixos.conf".text = ":aarch64:M::\\x7fELF\\x02\\x01\\x01\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x02\\x00\\xb7\\x00:\\xff\\xff\\xff\\xff\\xff\\xff\\xff\\x00\\xff\\xff\\xff\\xff\\xff\\xff\\x00\\xff\\xfe\\xff\\xff\\xff:/run/binfmt/aarch64:";
  boot= {
    kernelPackages = pkgs.linuxPackages_rpi4;
    loader = {
      grub.enable = false;
      raspberryPi = {
        enable = true;
        version = 4;
      };
    };
  };
}
```
### How to Build

This is what I did to set up my microsd. It's quite hacky, but it works. Any command below should be in a root shell (apart from the initial build).

1. Set up your host system with `qemu-aarch64` binfmt (https://nixos.wiki/wiki/NixOS_on_ARM#Crosscompiling).
2. Partition your SD card with a small FAT32 boot partition, and a large ext4 root partition.
3. Mount these to `/mnt` and `/mnt/boot`.
4. Build your system: `NIX_PATH="nixpkgs=path/to/repo" nix build '(import <nixpkgs/nixos> { configuration.imports = [ path/to/config.nix ]; }).system'`
5. Run `nixos-install --system $(readlink result)`. Activation will fail.
6. Run `install -D /etc/binfmt.d/nixos.conf /mnt/etc/binfmt.d/nixos/conf`, and `install -D /run/binfmt/aarch64 /mnt/run/binfmt/aarch64`
   This lets us run aarch64 executables in the chroot.
7. Run the activation scripts:
   `chroot /mnt /nix/var/nix/profiles/system/activate`
   `chroot /mnt /run/current-system/bin/switch-to-configuration boot`
   This may still fail. Repeat step 6 if so (nixos *really* doesn't like that
   we're trying to force non-sanctioned files in `/etc` and `/run`).
8. Find and run `passwd` as root: `ls /mnt/nix/store/*shadow*/bin/passwd` `chroot /mnt /nix/store/..../bin/passwd` to set your password.
8. Unmount, insert into the pi, and enjoy!
