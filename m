From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: initialConfig option + fixes
Date: Mon, 13 Aug 2018 17:52:17 +0000
Message-ID: <43089.rc209700339@nixpkgs.nixlore.dev>
In-Reply-To: <43089.rc206287585@nixpkgs.nixlore.dev>
References: <43089@nixpkgs.nixlore.dev> <43089.rc206287585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43089#discussion_r209700339
X-GitHub-Login: infinisil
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

Can't reproduce, with or without this change, the mentioned setting works without problems.
