From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Fri, 24 Apr 2020 20:57:29 +0000
Message-ID: <85522.rc414858716@nixpkgs.nixlore.dev>
In-Reply-To: <85522.rc411124528@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.rc411124528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r414858716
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

Yes. I thought about that. If you add these it means a  new R packages is more likely to *just work*. However, what you say about closures is true. A mitigating factor is that the target audience for R mainly wants a development environment with many packages. In that scenario you only pay the size price once. If you think certain packages should be removed from this list I would be willing to add them explicitly as needed. However I don't thing the list should be totally empty. Thoughts?
