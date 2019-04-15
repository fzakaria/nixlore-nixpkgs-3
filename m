From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Mon, 15 Apr 2019 14:11:29 +0000
Message-ID: <56555.rc275379594@nixpkgs.nixlore.dev>
In-Reply-To: <56555.rc275133192@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.rc275133192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r275379594
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/compiler-rt.nix b/pkgs/development/compilers/llvm/8/compiler-rt.nix
> @@ -60,7 +60,11 @@ stdenv.mkDerivation rec {
>      ln -s $out/lib/*/clang_rt.crtend-*.o $out/lib/crtend.o
>      ln -s $out/lib/*/clang_rt.crtbegin_shared-*.o $out/lib/crtbeginS.o
>      ln -s $out/lib/*/clang_rt.crtend_shared-*.o $out/lib/crtendS.o
> +  '' + stdenv.lib.optionalString stdenv.hostPlatform.isWasm ''
> +    ln -s $out/lib/*/* $out/lib
>    '';
>  
> +  NIX_LDFLAGS = stdenv.lib.optionalString stdenv.hostPlatform.isWasm "--allow-undefined --no-entry";

This is because libc hasn't been built yet. We could list these symbols for compiler-rt.nix but it's easiest to just pass this flag.
