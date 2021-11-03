From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Wed, 03 Nov 2021 18:14:44 +0000
Message-ID: <82455.c959797355@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-959797355
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an easier than reinstalling everything: The problem is just out-of-date firmware.

Currently, the firmware is only written on sd-image creation. If you want to have the latest updates, you need to update it manually. To get the firmware files, I built a small nix-file.

`build-firmware.nix`:
```nix
{ config, pkgs, ... }:

{
  imports = [
    <nixpkgs/nixos/modules/installer/sd-card/sd-image-aarch64.nix>
  ];

  system.build.firmware = pkgs.runCommand "firmware" {} ''
    mkdir firmware $out

    ${config.sdImage.populateFirmwareCommands}

    cp -r firmware/* $out
  '';
}
```
Steps to update firmware:
```sh
# mount firmware partition
mount /dev/disk/by-label/FIRMWARE /mnt

# backup old firmware
mkdir firmware.bak
cp /mnt/* firmware.bak

# build latest firmware
nix-build "<nixpkgs/nixos>" -I nixos-config=path/to/build-firmware.nix -A config.system.build.firmware

# install firmware
rm /mnt/*
cp result/* /mnt

# unmount and reboot
umount /mnt
reboot
```
