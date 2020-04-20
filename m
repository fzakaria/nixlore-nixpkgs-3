From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: Add support for custom nixpkgs argument
Date: Mon, 20 Apr 2020 06:26:06 +0000
Message-ID: <85570.rc411123428@nixpkgs.nixlore.dev>
In-Reply-To: <85570.rc411007353@nixpkgs.nixlore.dev>
References: <85570@nixpkgs.nixlore.dev> <85570.rc411007353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85570#discussion_r411123428
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -463,10 +463,15 @@ in
>                  A specification of the desired configuration of this
>                  container, as a NixOS module.
>                '';
> -              type = lib.mkOptionType {
> +              type = let
> +                confPkgs = if config.pkgs == null then pkgs else config.pkgs;

I did this at first but it causes ofborg re-evaluate all packages (and fail).
