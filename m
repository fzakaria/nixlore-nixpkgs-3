From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Mon, 08 Jul 2019 20:29:55 +0000
Message-ID: <22014.c509379708@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-509379708
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an SD card port on my PC, I flashed the sd card ISO on an USB and it boots just fine, I have managed to install NixOS by copying the contents of the USB to the SD card using `dd`. Is it possible to go through the normal NixOS installation process instead? I have tried with this config, it would not boot.

    boot.kernelPackages = pkgs.linuxPackages_latest;
    boot.kernelParams = [ "cma=32M" "console=tty0" ];
    boot.consoleLogLevel = 7;

    boot.loader.generic-extlinux-compatible.enable = true;
    boot.loader.grub.enable = false;
    boot.loader.raspberryPi = {
        enable = true;
        uboot.enable = true;
        version = 3;

        firmwareConfig = ''
            gpu_mem=16
        '';
    };

    fileSystems."/" = {
        device = "/dev/disk/by-label/nixos";
        fsType = "ext4";
    };

EDIT: Alright, it seems like `u-boot` won't boot off ext4, I just had to add a `/boot` vfat partition and it boots fine.
