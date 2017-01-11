From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom based Bluetooth does not work on Dell XPS 15 9550
Date: Wed, 11 Jan 2017 09:23:41 +0000
Message-ID: <21797.c271818924@nixpkgs.nixlore.dev>
In-Reply-To: <21797@nixpkgs.nixlore.dev>
References: <21797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21797#issuecomment-271818924
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could adapt this project https://github.com/winterheart/broadcom-bt-firmware or this package https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=bcm20702a1-firmware and create a new package in: `pkgs/os-specific/linux/firmware`
If the license is set to unfree, hydra won't build it automatically. That way license conditions would not be hurt. The resulting packages can be added to:
```
hardware = {
  firmware = [pkgs.<packagename>];
  enableAllFirmware = true;
}
```
It might also an option to add the package to `./nixos/modules/hardware/all-firmware.nix`. Then everybody using `enableAllFirmware` would automatically get it.
