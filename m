From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 3.450 -> 3.47
Date: Wed, 17 Jul 2019 09:27:17 +0000
Message-ID: <64474.rc304304523@nixpkgs.nixlore.dev>
In-Reply-To: <64474.rc303653035@nixpkgs.nixlore.dev>
References: <64474@nixpkgs.nixlore.dev> <64474.rc303653035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64474#discussion_r304304523
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cfitsio/default.nix b/pkgs/development/libraries/cfitsio/default.nix
> @@ -2,22 +2,25 @@
> [...]
>  # Optional dependencies
>  , bzip2 ? null }:
> -
> -stdenv.mkDerivation rec {
> +let
> +  trimmedVersion = "3.47";
> +in stdenv.mkDerivation rec {
>    name = "cfitsio-${version}";

Version numbering in `cfitsio` is a bit of mess, but they seem to have dropped the extra `0`, as the name of the tarball suggests. I would therefore go for 3.47.
