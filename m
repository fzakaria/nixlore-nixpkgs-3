From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config request: put in useDHCP stuff in hardware-configuration.nix
Date: Wed, 01 Apr 2020 11:52:32 +0000
Message-ID: <73595.c607203714@nixpkgs.nixlore.dev>
In-Reply-To: <73595@nixpkgs.nixlore.dev>
References: <73595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73595#issuecomment-607203714
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you put `networking.interfaces.enp0s31f6.useDHCP = true;` into `hardware-configuration.nix`, you can't change it to `false` without it getting overwritten by the next run of `nixos-generate-config`. (you might want to do that when you added a new harddrive or changed other hardware)

You also have other hardware specific settings in `configuration.nix`, like `boot.loader.grub.device = "/dev/sda";` (would be xvda on a Xen VM) or your static IP config.

I recommend to use a modular config when you have multiple NixOS systems. See my config for example. I have a `configuration.nix` for every machine, but have shared configs in  "profiles", like desktop or gaming.

https://github.com/davidak/nixos-config/blob/504cc5c256c337486b6598ba07e46b2307f0d759/machines/thinkpad_X230/configuration.nix

This is not a bug or regression and should not block 20.03 release.
