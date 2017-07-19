From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathematica: fix library paths
Date: Wed, 19 Jul 2017 11:21:38 +0000
Message-ID: <27440.rc128218793@nixpkgs.nixlore.dev>
In-Reply-To: <27440.rc127646850@nixpkgs.nixlore.dev>
References: <27440@nixpkgs.nixlore.dev> <27440.rc127646850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27440#discussion_r128218793
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -93,6 +94,12 @@ stdenv.mkDerivation rec {
>  
>      echo "=== Running MathInstaller ==="
>      ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/Mathematica -silent
> +
> +    # Fix library paths

Yet this might just work for now:
https://abi-laboratory.pro/tracker/timeline/zlib/index.html

The ABI change in 1.2.10 for deflate_copyright is probably just that 1.2.10 is one character longer than 1.2.9:
```
const char deflate_copyright[] =
   " deflate 1.2.8 Copyright 1995-2013 Jean-loup Gailly and Mark Adler ";
```
