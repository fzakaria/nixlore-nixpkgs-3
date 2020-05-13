From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd: missing systemd units proc-sys-fs-binfmt_misc.mount
Date: Wed, 13 May 2020 14:15:01 +0000
Message-ID: <87687.c628018137@nixpkgs.nixlore.dev>
In-Reply-To: <87687@nixpkgs.nixlore.dev>
References: <87687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87687#issuecomment-628018137
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has last been touched in https://github.com/NixOS/nixpkgs-channels/commit/eb862c48ddc288243c5447e8decc623b10ef165c.

I see we set `additionalUpstreamSystemUnits` in `nixos/modules/system/boot/binfmt.nix` if `boot.binfmt.registrations != {}`, so we could move https://github.com/NixOS/nixpkgs-channels/blob/f75784a33bd8b6944c18f8543e5fb4648bb7f8f3/nixos/modules/system/boot/systemd.nix#L1038 there as well.

After reading a bit on `systemd-binfmt.service` and `binfmt.d`, is this currently halfway broken? Maybe more of the logic should be moved into `nixos/modules/system/boot/binfmt.nix`…
