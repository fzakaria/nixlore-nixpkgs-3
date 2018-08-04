From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: initialConfig option + fixes
Date: Sat, 04 Aug 2018 19:41:17 +0000
Message-ID: <43089.rc207717676@nixpkgs.nixlore.dev>
In-Reply-To: <43089.rc206287585@nixpkgs.nixlore.dev>
References: <43089@nixpkgs.nixlore.dev> <43089.rc206287585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43089#discussion_r207717676
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -45,12 +50,14 @@ let
>        ipfs --local config Mounts.IPNS ${cfg.ipnsMountDir}
>      '' + concatStringsSep "\n" (collect
>            isString
> -          (mapAttrsRecursive
> -            (path: value:
> +          (mapAttrsRecursiveCond (value: ! value ? _type)
> +            (path: value: let
> +              value' = if value ? _type then value.content else value;

`services.ipfs.extraConfig.Swarm.AddrFilters = [];` wouldn't work right now in master, because the attrset `Swarm` is not flattened into a simple attrset at the time the recursive map is evaluated. I can't explain why, because I don't understand it myself. I only know that the attrset I'm expecting is in `.contents` whenever `.type` is present.
