From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Mon, 20 Apr 2020 06:28:32 +0000
Message-ID: <85522.rc411124528@nixpkgs.nixlore.dev>
In-Reply-To: <85522.patch.730cb6b7b6c0@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.patch.730cb6b7b6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r411124528
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -30,7 +30,12 @@ let
> [...]
>      inherit doCheck requireX;
> -    propagatedBuildInputs = depends;
> +    propagatedBuildInputs = depends  ++ ( with pkgs;
> +      # packages assumed very often by R package tools are added to buildInputs
> +      (lib.optionals stdenv.isDarwin [ libiconv flock which ])
> +      ++ [ pkgs.gsl liblapack gmp.dev gtk2.dev bzip2.dev pkgs.pkgconfig
> +           lzma icu.dev pcre.dev zlib.dev curl.dev libpng libtiff libjpeg
> +         ]);

This will increase the closure size quite a bit for packages that don't need this dependencies.

I'm assuming this is an optimization for your time since it is hard to track down who needs what, but for including this in nixpkgs I think it would be smart to add it on per package basis. I'm no expert in R, but I would assume this would apply also to rPackages. But I understand it adds much more work.
