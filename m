From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil, fix #78921
Date: Tue, 25 Feb 2020 02:50:23 +0000
Message-ID: <80224.rc383631735@nixpkgs.nixlore.dev>
In-Reply-To: <80224.rc383620947@nixpkgs.nixlore.dev>
References: <80224@nixpkgs.nixlore.dev> <80224.rc383620947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80224#discussion_r383631735
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
>        #--enable-inline-jumps
>        #--enable-char-size=1" ; default is 4
>      )
> +    export CC=${gcc}/bin/gcc CXX=${gcc}/bin/g++ \

I don't remember how much slower clang-generated code it, but it's a significant factor. 200MB of space is cheap these days, speed is not. If you want a slow Scheme, there is plenty of competition to Gambit.

Can you try the two recipes and compare the generated code on some benchmarks?

And even if we pick clang, we probably want the path hardcoded with some `CC=` statement, instead of randomly inherited from the `$PATH`.
