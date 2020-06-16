From: "lafka" <lafka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Tue, 16 Jun 2020 15:09:23 +0000
Message-ID: <82455.c644826244@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-644826244
X-GitHub-Login: lafka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm no HDMI display RPI 3B+ with [build 122365321](https://hydra.nixos.org/build/122365321).

Booting up with serial console (first setting `console=ttyS1,115200n8` in `/boot/extlinux/extlinux.conf`)
Setting up minimal configuration and reverting to 4.19 kernel works:

```
{ config, pkgs, lib, ... }:
{
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;
 
  boot.kernelPackages = pkgs.linuxPackages_4_19;
  
  boot.kernelParams = ["cma=32M"];
    
  fileSystems = {
    "/" = {
      device = "/dev/disk/by-label/NIXOS_SD";
      fsType = "ext4";
    };
  };
}
```
Going back to latest kernel does not have any effect. Connected to VGA on monitor, HDMI adapter used on rpi.

One question, what power supply do you use? I'm using a 2.4A supply but still getting a few "undervoltage" messages on console, maybe related?
