From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guile-sdl2: 0.1.0 -> 0.2.0
Date: Thu, 28 Sep 2017 10:12:22 +0000
Message-ID: <29887.rc141578779@nixpkgs.nixlore.dev>
In-Reply-To: <29887.rc141565331@nixpkgs.nixlore.dev>
References: <29887@nixpkgs.nixlore.dev> <29887.rc141565331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29887#discussion_r141578779
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-sdl2/default.nix b/pkgs/development/guile-modules/guile-sdl2/default.nix
> @@ -1,46 +1,38 @@
> [...]
> +{ stdenv, fetchurl, guile, libtool, pkgconfig
> +, SDL2, SDL2_image, SDL2_ttf, SDL2_mixer
> +}:
> +
> +let
> +  name = "${pname}-${version}";
> +  pname = "guile-sdl2";
> +  version = "0.2.0";

I think that in general these attrs are put into mkDerivation because `rec` version is shorter, and they can be used from other derivations — for example, grep `.version}` in the repository.
