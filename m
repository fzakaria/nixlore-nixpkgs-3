From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guile-sdl2: 0.1.0 -> 0.2.0
Date: Thu, 28 Sep 2017 10:39:22 +0000
Message-ID: <29887.rc141583819@nixpkgs.nixlore.dev>
In-Reply-To: <29887.rc141565331@nixpkgs.nixlore.dev>
References: <29887@nixpkgs.nixlore.dev> <29887.rc141565331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29887#discussion_r141583819
X-GitHub-Login: vyp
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

Oh that seems really useful, I didn't think about that.

So I adopted this style after seeing it somewhere, mainly just because of `version` and how putting it in `let` can remove the need for `rec` in a lot of cases. And otherwise if this was not done, `rec` seemed to nearly always be needed, which didn't seem right.

Anyway in that case I'll switch to setting `version` too in `mkDerivation`, thanks for mentioning this. :)
