From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-artwork: Keeps new wallpaper compatible with old path.
Date: Wed, 05 Sep 2018 10:04:28 +0000
Message-ID: <46074.rc215208691@nixpkgs.nixlore.dev>
In-Reply-To: <46074.rc215105872@nixpkgs.nixlore.dev>
References: <46074@nixpkgs.nixlore.dev> <46074.rc215105872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46074#discussion_r215208691
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchurl }:
>  
>  let
> -  mkNixBackground = { name, src, description }:
> +  mkNixBackground = { name, src, description, installPhase ? "" }:

I guess it is ok. Alterantives would be `overrideAttrs` or adding `runHook postInstall` in installPhase and inheriting `postInstall`.
