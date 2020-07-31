From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Fri, 31 Jul 2020 06:25:45 +0000
Message-ID: <81172.c666953033@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-666953033
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Is it possible to disable iptables-support in Systemd?
> > 
> > 
> > It might be easier to just use `iptables-switch` branch as nixpkgs.
> 
> I tried to do this by adding
> 
> ```
> let
> [...]
>   pkgs = import (builtins.fetchTarball {
>     name = "nixpkgs-iptables-switch";
>     url = "https://github.com/misuzu/nixpkgs/archive/iptables-switch.tar.gz";
>     sha256 = "15vfiq2480mx8f87dr26pk293xb1vxajc34m912zy69dh8xnwkb2";
>   }) { config = { allowUnfree = true; }; };
> ```
> 
> into my `configuration.nix`. Unfortunately it seems that `nixos-rebuild` is going to rebuild every package on my system and after some hours some packages fail to compile :( Is there any binary cache I could use for this branch?

No only things merged into nixpkgs into master/staging will be picked up by hydra eventually.

> 
> Or is it possible to build systemd on NixOS without `libiptc`?

It's optional but I don't think we will disable it.
