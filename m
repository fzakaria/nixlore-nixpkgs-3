From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Wed, 06 May 2020 13:17:09 +0000
Message-ID: <86843.rc420781555@nixpkgs.nixlore.dev>
In-Reply-To: <86843.rc420715945@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev> <86843.rc420715945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#discussion_r420781555
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -13,29 +15,35 @@
> [...]
> +# so I stick with -O1, which is also the default for Gambit.
>  
>  stdenv.mkDerivation rec {
> -  pname = "gambit";
> -  inherit version;
> -  inherit src;
>  
> +  optimizationSetting = "-O1";

Maybe make it an argument of the function then? Right now it is defined in a way that is very hard to override, as `configureFlags` use _Nix_ variable expansion, not built-time shell parameter expansion.
