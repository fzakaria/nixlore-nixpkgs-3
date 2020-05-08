From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Fri, 08 May 2020 00:07:55 +0000
Message-ID: <85522.rc421863083@nixpkgs.nixlore.dev>
In-Reply-To: <85522.rc411124528@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.rc411124528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r421863083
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

On the target audience, it might be the case that the nix/R user only runs batch jobs and need only a few R packages at a time. That would be a fair comment. On the other hand, I can confidently say that there are few if any data scientists using nix/R to build and maintain a dev environment that includes bioconductor packages. That's what prompted me to attempt to improve the situation. Even if this PR got merged, serious problems remain for source packages that update frequently. We don't need a poll to see how conda supports those users better right now.
