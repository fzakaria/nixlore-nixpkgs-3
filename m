From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Wed, 27 Dec 2017 10:48:01 +0000
Message-ID: <33057.rc158796439@nixpkgs.nixlore.dev>
In-Reply-To: <33057.patch.fac3d49e486c@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev> <33057.patch.fac3d49e486c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#discussion_r158796439
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -1,11 +1,11 @@
> [...]
> +# check fails; returns `true` otherwise.
>  
> -{ lib, config, system, meta, derivationArg, mkDerivationArg }:
> +{ lib, config, system, meta, derivationArg }:
>  
>  let
> -  attrs = mkDerivationArg; # TODO: probably get rid of passing this one
> +  attrs = derivationArg // { inherit meta; };

Revert this line, or keep it for another patch.  Doing this will actually create a new attribute set based on `derivationArg` only to lookup the `meta` attribute, while doing this on the `mkDerivationArg` will not create any new attribute set.
