From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Fri, 08 May 2020 08:56:28 +0000
Message-ID: <85522.rc422029155@nixpkgs.nixlore.dev>
In-Reply-To: <85522.rc411124528@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.rc411124528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r422029155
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

> In the current branch there are packages already added to every R derivation, whether they are needed or not.

Which ones are you referring to?

> On the target audience, it might be the case that the nix/R user only runs batch jobs and need only a few R packages at a time.

Nobody said that. I all said was that I don't like it when people try to justify technical decisions with the needs of some "silent majority" without any evidence that they have actual knowledge about the needs of that group. I'd rather you speak for what *you* need than about what some mystical "target audience" needs.
