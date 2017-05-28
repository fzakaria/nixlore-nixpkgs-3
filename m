From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub installer: remove old kernels before copying new ones.
Date: Sun, 28 May 2017 10:00:52 +0000
Message-ID: <26165.c304504257@nixpkgs.nixlore.dev>
In-Reply-To: <26165@nixpkgs.nixlore.dev>
References: <26165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26165#issuecomment-304504257
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a little around my last statement -- seems it's half-false. It won't be _garbage collected_ but _its profile will be removed_ (collector won't touch it because of `/run/booted-system` symlink). Because `install-grub.pl` looks only at profiles however it will happily remove it. So you could be left with no kernels in `/boot` following this route:

1. `nixos-rebuild switch`
2. `nix-collect-garbage -d`
3. `nixos-rebuild switch`, cut the power in the middle of `install-grub.pl`

A proper way to fix this would be to not remove kernels from `/run/booted-system` until the configuration file was replaced. I'll look at this (possibly this is also a problem for `systemd-boot` installer).
