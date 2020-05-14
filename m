From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 14 May 2020 20:03:22 +0000
Message-ID: <63720.c628858247@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-628858247
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what worked for me, from my recollection:

1. Boot the pi4 from sd-image-raspberrypi4.nix
2. `sudo mount /dev/mmcblk0p1 /boot` (this doesn't happen by default for some reason, but is necessary to make things work)
2. Run `nixos-generate-config`. Because we already mounted /boot, the `hardware-configuration.nix` will be generated correctly.
3. Edit /etc/nixos/configuration.nix by removing (or commenting out) the grub stuff and adding this instead:
```nix
{
  boot.loader.grub.enable = false;
  boot.loader.raspberryPi.enable = true;
  boot.loader.raspberryPi.version = 4;
  boot.kernelPackages = pkgs.linuxPackages_rpi4;
}
```
4. `sudo nixos-rebuild switch`

Also make sure you have some way to log in before rebooting. :)
