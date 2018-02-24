From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Clean up platform conditionals
Date: Sat, 24 Feb 2018 08:37:37 +0000
Message-ID: <35450.rc170415739@nixpkgs.nixlore.dev>
In-Reply-To: <35450.rc170414734@nixpkgs.nixlore.dev>
References: <35450@nixpkgs.nixlore.dev> <35450.rc170414734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35450#discussion_r170415739
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/bootstrap.nix b/pkgs/development/compilers/openjdk/bootstrap.nix
> @@ -40,13 +41,13 @@ let
> [...]
> +      patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux*.so.2 $i || true
> +      patchelf --set-rpath "${stdenv.cc.libc}/lib:$LIBDIRS" $i || true
>      done
>  
>      find $out -name \*.so\* | while read lib; do
> -      patchelf --set-interpreter ${glibc.out}/lib/ld-linux*.so.2 $lib || true
> -      patchelf --set-rpath "${glibc.out}/lib:${stdenv.cc.cc.lib}/lib:$LIBDIRS" $lib || true
> +      patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux*.so.2 $lib || true

There are nss modules in glibc, but musl don't support those anyway.
On at least NixOS we also use nscd, which is apparently also supported by musl. 
I have not seen any port of jdk, that uses anything but glibc though.
