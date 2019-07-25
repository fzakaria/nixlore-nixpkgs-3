From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.qt5.qtbase fails to build
Date: Thu, 25 Jul 2019 17:08:47 +0000
Message-ID: <63829.c515128409@nixpkgs.nixlore.dev>
In-Reply-To: <63829@nixpkgs.nixlore.dev>
References: <63829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63829#issuecomment-515128409
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to compile (almost) the full plasma 5 desktop with:

> ```diff
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -7241,7 +7241,7 @@ in
>    gerbil-unstable = callPackage ../development/compilers/gerbil/unstable.nix { stdenv = gccStdenv; };
>  
>    gccFun = callPackage ../development/compilers/gcc/7;
> -  gcc = gcc7;
> +  gcc = if stdenv.isi686 then gcc6 else gcc7;
>    gcc-unwrapped = gcc.cc;
>  
>    gccStdenv = if stdenv.cc.isGNU then stdenv else stdenv.override {
> ```

To get everything to build required some application of:

* https://github.com/coreyoconnor/nixpkgs/commit/fa15d1362f752e985ceecfeee004a8af684041eb

However, while that passes the plasma5 test on my branch I can't actually get plasma to run on my desktop. Nor can I get many QT apps to run. Those issues may be regressions from #64720 until that's verified I'm reluctant to open a PR with those workarounds.

Tho compiling and failing is better than not compiling for dev I suppose...
