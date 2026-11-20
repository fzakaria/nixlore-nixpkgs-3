From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/swap: allow using fallocate for swapfiles
Date: Fri, 20 Nov 2026 13:09:40 +0000
Message-ID: <589996.rc4642809169@nixpkgs.nixlore.dev>
In-Reply-To: <589996.patch.9a38de3cb3ae@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev> <589996.patch.9a38de3cb3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996#discussion_r4642809169
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120130940.XBTX3XBl4it1-6MYt0iQjOeFyDfSZGnlbhshBZcsw2U@z>

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -202,6 +202,17 @@ let
> [...]
>  
> +        zeroize = mkOption {
> +          default = true;
> +          example = false;
> +          type = types.bool;
> +          description = ''
> +            Whether the device should be initialized with zeros. If `false` and the device is a
> +            non-btrfs swapfile, it will use {manpage}`fallocate(1)` instead of {manpage}`dd(1)`

Is there any check to see if it is on btrfs? Would that even be relevant?
