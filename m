From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.03 minimal fails fresh install (systemd-boot-builder)
Date: Mon, 23 Apr 2018 23:43:15 +0000
Message-ID: <38477.c383756768@nixpkgs.nixlore.dev>
In-Reply-To: <38477@nixpkgs.nixlore.dev>
References: <38477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38477#issuecomment-383756768
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, [`boot.loader.grub.efiInstallAsRemovable`](https://nixos.org/nixos/options.html#boot.loader.grub.efiinstallasremovable) can be used with grub,

> If you turn this feature on, GRUB will install itself in a special location within efiSysMountPoint (namely EFI/boot/boot$arch.efi) which the firmwares are hardcoded to try ~~first~~, regardless of NVRAM EFI variables.

This will put the bootloader in the default fallback location. While it is documented as "hardcoded to try first", I'm not sure this is right. It will, though, try to boot that specific location when no other option is possible.

As a final alternative, adding [rEFInd](https://nixos.wiki/wiki/REFInd) at `/EFI/boot/bootx64.efi` in the ESP (the fallback location) can help; rEFInd will scan for existing EFI programs on the ESP partitions, which would allow selecting systemd-boot.

Though, all of this assumes that the installation process finished.

* * *

EDIT: For anyone reading this in the (hopefully) few hours left until the channel bumps and the iso updates on the website

 * https://hydra.nixos.org/build/73334588

This build is the iso built in the same evaluation that ~~is probably going to be the next channel update. (Only one test is left to run AFAIK.)~~

> EDIT^2: There was a failure (chromium) known issue, may be a bit longer to see a fixed iso... (Even the core devs cannot cheat the build pipeline to ship a fixed iso.) The linked iso should be safe (AFAIK) to use.

* * *

> I do remind any users in the future that using a random iso image from the past to fix a similar issue may not be a productive use of your time. A similar issue may come from an entirely different cause. :)
