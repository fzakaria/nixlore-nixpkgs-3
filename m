From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config request: put in useDHCP stuff in hardware-configuration.nix
Date: Wed, 01 Apr 2020 12:47:48 +0000
Message-ID: <73595.c607228614@nixpkgs.nixlore.dev>
In-Reply-To: <73595@nixpkgs.nixlore.dev>
References: <73595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73595#issuecomment-607228614
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you put networking.interfaces.enp0s31f6.useDHCP = true; into hardware-configuration.nix, you can't change it to false without it getting overwritten by the next run of nixos-generate-config. (you might want to do that when you added a new harddrive or changed other hardware)

Good point. But I think that just means the setting should be generated with mkDefault in hardware-configuration.nix and we should assume that the user will override this (permanently) in configuration.nix, _if they like_.

> You also have other hardware specific settings in configuration.nix, like boot.loader.grub.device = "/dev/sda"; (would be xvda on a Xen VM) or your static IP config.

"/dev/sda" can be removed if using UEFI. Having static IP in configuration.nix is something the user may chose to do, it's not forced by the installer.

> This is not a bug or regression

I disagree. Creating auto-install script for NixOS becomes harder now, because one cannot deploy a fixed configuration.nix.

> and should not block 20.03 release.

I realize it will not (based on feedback in https://github.com/NixOS/nixpkgs/issues/75515), but I wish it did.

I think this issue is a result of deprecating networking.useDHCP, which I object to: https://github.com/NixOS/nixpkgs/issues/75515.
