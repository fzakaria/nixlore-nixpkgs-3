From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screamingfrogseospider: init at 12.4
Date: Mon, 16 Dec 2019 16:06:57 +0000
Message-ID: <65437.rc358319336@nixpkgs.nixlore.dev>
In-Reply-To: <65437.patch.737fda2de531@nixpkgs.nixlore.dev>
References: <65437@nixpkgs.nixlore.dev> <65437.patch.737fda2de531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65437#discussion_r358319336
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/screamingfrogseospider/default.nix b/pkgs/tools/misc/screamingfrogseospider/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, lib, fetchurl, dpkg, oraclejre }:
> +with lib;
> +let
> +  version = "11.3";
> +  url = "https://download.screamingfrog.co.uk/products/seo-spider/screamingfrogseospider_${version}_all.deb";
> +  sha256 = "a6a7b9434dadcd0ca5d486df16386ce317ed7d4d2f7acc2730156e13859368f9";
> +in stdenv.mkDerivation rec {

Why did you felt like you need the `let` + `in` syntax? Why not just use everything inside `mkDerivation`?
