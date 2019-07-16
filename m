From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 3.450 -> 3.47
Date: Tue, 16 Jul 2019 06:36:05 +0000
Message-ID: <64474.rc303746564@nixpkgs.nixlore.dev>
In-Reply-To: <64474.rc303653035@nixpkgs.nixlore.dev>
References: <64474@nixpkgs.nixlore.dev> <64474.rc303653035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64474#discussion_r303746564
X-GitHub-Login: xbreak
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

Thanks, will fix that.

Regarding the version number it would be nice to go for the 3.47 since it seems to be the one exclusively used in the library itself (homepage is inconsistent). If it wasn't for the Nixpkgs history of using the long versions I'd say yes definitely. The downside to if we change is that the new package version may look like a downgrade (do we care?). See also other distros on [repology](https://repology.org/project/cfitsio/information). 

Please let me know which way to go and I'll update the PR.
