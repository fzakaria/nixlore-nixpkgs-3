From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guile-sdl2: 0.1.0 -> 0.2.0
Date: Thu, 28 Sep 2017 14:08:33 +0000
Message-ID: <29887.rc141628138@nixpkgs.nixlore.dev>
In-Reply-To: <29887.rc141565331@nixpkgs.nixlore.dev>
References: <29887@nixpkgs.nixlore.dev> <29887.rc141565331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29887#discussion_r141628138
X-GitHub-Login: seppeljordan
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

I do not have strong feelings about the `rec` but just so you know:  there is a function called `builtins.parseDrvName` to get version info from derivation name.  Which makes putting version into the derivation a second time not necessary.  Because `parseDrvName` should work with far more derivations than asking for a `version` attribute using the builtin function would be more desirable anyway, at least in my opinion.
