From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Thu, 07 May 2020 17:11:29 +0000
Message-ID: <85522.rc421661972@nixpkgs.nixlore.dev>
In-Reply-To: <85522.rc411124528@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.rc411124528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r421661972
X-GitHub-Login: peti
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

> A mitigating factor is that the target audience for R mainly wants a development environment with many packages. In that scenario you only pay the size price once.

I don't believe that you can legitimately speak for "the target audience" unless you have polled them first in some significant way. As it is, we don't know other people want. We can only speak about what *we* want.

Personally, I want accurate dependencies. I don't want packages to depend on stuff that they actually don't depend on. Furthermore, this is a guiding principle we have applied all over Nixpkgs, not just for R. This change goes against that design goal.
