From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cozette: Init at 1.5.1
Date: Mon, 24 Feb 2020 17:24:35 +0000
Message-ID: <80913.rc383404598@nixpkgs.nixlore.dev>
In-Reply-To: <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
References: <80913@nixpkgs.nixlore.dev> <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80913#discussion_r383404598
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, fetchurl, mkfontscale }:
> +
> +let
> +  version = "1.5.1";
> +  releaseUrl =
> +    "https://github.com/slavfox/Cozette/releases/download/v.${version}";
> +in stdenv.mkDerivation rec {

Looks like you clobbered the `pname` and `version` attributes. Please add them back. Since you `let`-bind `version`, I believe you can just use an `inherit version;` instead of `version = version;`.
