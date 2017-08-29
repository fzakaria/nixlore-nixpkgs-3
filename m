From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Tue, 29 Aug 2017 13:28:17 +0000
Message-ID: <28621.rc135788531@nixpkgs.nixlore.dev>
In-Reply-To: <28621.patch.5050c5638235@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev> <28621.patch.5050c5638235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#discussion_r135788531
X-GitHub-Login: mguentner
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

This should be in `preStart` as normal users like `ipfs` are not allowed to create the directories `/ipfs` `/ipns`.
However ipfs is not initialized in `preStart`, so `$(ipfs --local config Mounts.IPFS)` is not possible. Maybe make the mount points configurable in nix and then use `cfg.ipfsMountPoint` and set pass that to ipfs accordingly.
