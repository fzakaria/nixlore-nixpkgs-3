From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Tue, 29 Aug 2017 17:30:21 +0000
Message-ID: <28621.rc135858801@nixpkgs.nixlore.dev>
In-Reply-To: <28621.rc135788531@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev> <28621.rc135788531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#discussion_r135858801
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -158,34 +172,28 @@ in
> [...]
> +        ipfs --local config Addresses.Gateway ${cfg.gatewayAddress}
>        '' + optionalString cfg.autoMount ''
> -        ${ipfs}/bin/ipfs --local config Mounts.FuseAllowOther --json true
> -        mkdir -p $(${ipfs}/bin/ipfs --local config Mounts.IPFS)
> -        mkdir -p $(${ipfs}/bin/ipfs --local config Mounts.IPNS)
> +        ipfs --local config Mounts.FuseAllowOther --json true
> +        mkdir -p $(ipfs --local config Mounts.IPFS)
> +        mkdir -p $(ipfs --local config Mounts.IPNS)

Come to think of it, that stuff shouldn't be part of the -init service anyway. I'll move it to the preStart of the other 3 daemon services.
