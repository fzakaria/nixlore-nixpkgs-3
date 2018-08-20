From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Mon, 20 Aug 2018 16:04:43 +0000
Message-ID: <45340.rc211318228@nixpkgs.nixlore.dev>
In-Reply-To: <45340.rc211170001@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev> <45340.rc211170001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#discussion_r211318228
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
> @@ -260,7 +261,12 @@ stdenv.mkDerivation ({
> [...]
>      export CXXFLAGS_FOR_TARGET="-Wl,-rpath,$prefix/lib/amd64 $CXXFLAGS_FOR_TARGET"
>      export CFLAGS_FOR_TARGET="-Wl,-rpath,$prefix/lib/amd64 $CFLAGS_FOR_TARGET"
> -  '';
> +  '' + (if hostPlatform != targetPlatform && targetPlatform.isPower then ''
> +    # the float128 detection in cross-gcc and glibc is a little busted. since glibc doesn't compile without float128 support, fix it.
> +    sed 's/-mfloat128/-mfloat128-type -mfloat128/g' -i libgcc/configure
> +    # this file also includes totally unneeded headers which are not available in cross-compilation. remove them.
> +    sed -E 's/#include <(string|stdlib|ctype).h>//' -i libgcc/config/rs6000/float128-ifunc.c

Makes sense. So like this?
```
# the float128 detection in cross-gcc and glibc is a little busted. since glibc doesn't compile without float128 support, fix it.
+ "\nsed 's/-mfloat128/-mfloat128-type -mfloat128/g' -i libgcc/configure"
# this file also includes totally unneeded headers which are not available in cross-compilation. remove them.
+"\nsed -E 's/#include <(string|stdlib|ctype).h>//' -i libgcc/config/rs6000/float128-ifunc.c"
```
Anyway, it turns out this hack was also obsoleted by just using `--with-long-double-128 --enable-softfloat` and I just overlooked it when cleaning up …
