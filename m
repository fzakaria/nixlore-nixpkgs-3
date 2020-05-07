From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Thu, 07 May 2020 23:41:07 +0000
Message-ID: <85522.rc421854996@nixpkgs.nixlore.dev>
In-Reply-To: <85522.rc411124528@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.rc411124528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r421854996
X-GitHub-Login: timsears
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

In the current branch there are packages already added to every R derivation, whether they are needed or not. The question is what is the criteria for adding those?  I am sure I added some that are reasonable, but perhaps some should be done per-package. What's the right decision process? Should it include likelihood/ease of adding a future R package to nixpkgs? If not, we could make all dependencies explicit. More accurate, smaller closure size. But more breakage, more effort now and more in the future. I honestly don't know the correct answer here.
