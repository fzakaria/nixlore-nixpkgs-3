From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: initialConfig option + fixes
Date: Mon, 30 Jul 2018 22:58:30 +0000
Message-ID: <43089.rc206348663@nixpkgs.nixlore.dev>
In-Reply-To: <43089.rc206287585@nixpkgs.nixlore.dev>
References: <43089@nixpkgs.nixlore.dev> <43089.rc206287585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43089#discussion_r206348663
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

Attrsets in configuration.nix evaluate to these kind of attrset wrappers (for purposes of handling `mkOverride` IIUC), rather than the attrsets literally provided. I had not sufficiently tested using attrsets as values, so I only recently found this change was necessary for proper marshalling.
