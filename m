From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement graphicsmagick-imagemagick-compat
Date: Sat, 28 Apr 2018 05:22:01 +0000
Message-ID: <39130.rc184840691@nixpkgs.nixlore.dev>
In-Reply-To: <39130.rc184840575@nixpkgs.nixlore.dev>
References: <39130@nixpkgs.nixlore.dev> <39130.rc184840575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39130#discussion_r184840691
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/rivet/default.nix b/pkgs/development/libraries/physics/rivet/default.nix
> @@ -1,4 +1,10 @@
> -{ stdenv, fetchurl, fastjet, ghostscript, gsl, hepmc, imagemagick, less, python2, texlive, yoda, which, makeWrapper }:
> +{ stdenv, fetchurl, fastjet, ghostscript, graphicsmagick-imagemagick-compat,
> +gsl, hepmc, imagemagick, less, python2, texlive, yoda, which, makeWrapper,
> +use_gm ? true }:
> +
> +let
> +  convert = if use_gm then graphicsmagick-imagemagick-compat else imagemagick.out;

Great idea!
