From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Clean up platform conditionals
Date: Sat, 24 Feb 2018 11:42:38 +0000
Message-ID: <35450.rc170419356@nixpkgs.nixlore.dev>
In-Reply-To: <35450.rc170414734@nixpkgs.nixlore.dev>
References: <35450@nixpkgs.nixlore.dev> <35450.rc170414734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35450#discussion_r170419356
X-GitHub-Login: andir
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

While we are touching this wouldn't it make sense to use `$NIX_CC/nix-support/dynamic-linker` instead of `ld-linux*.so.2`?

In my yet not working WIP for aarch64 for openjdk I had to do that. Due to time constraints that work might not continue soon on my end thought..
