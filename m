From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Mon, 16 Jul 2018 22:17:57 +0000
Message-ID: <43559.rc202842384@nixpkgs.nixlore.dev>
In-Reply-To: <43559.rc202754713@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev> <43559.rc202754713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#discussion_r202842384
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.3.nix b/pkgs/development/compilers/ghc/8.4.3.nix
> @@ -46,8 +48,7 @@ let
>      include mk/flavours/\$(BuildFlavour).mk
>      endif
>      DYNAMIC_GHC_PROGRAMS = ${if enableShared then "YES" else "NO"}
> -  '' + stdenv.lib.optionalString enableIntegerSimple ''
> -    INTEGER_LIBRARY = integer-simple
> +    INTEGER_LIBRARY = ${if enableIntegerSimple then "integer-simple" else "integer-gmp"}

Yes agreed heartily with both. Great change and please back-port!
