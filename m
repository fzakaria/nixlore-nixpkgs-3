From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskell generic-builder: Use strictDeps always
Date: Wed, 27 Jun 2018 02:23:20 +0000
Message-ID: <41420.rc198349629@nixpkgs.nixlore.dev>
In-Reply-To: <41420.patch.57bb96d65930@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev> <41420.patch.57bb96d65930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420#discussion_r198349629
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -5,7 +5,7 @@
>  # stripLen acts as the -p parameter when applying a patch.
>  
>  { lib, fetchurl, patchutils }:
> -{ stripLen ? 0, extraPrefix ? null, excludes ? [], ... }@args:
> +{ stripLen ? 0, extraPrefix ? null, excludes ? [], includes ? [], ... }@args:

Could this be causing a mass rebuild somehow? This is the only thing in here that could touch darwin stdenv - right?
