From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Fri, 01 Mar 2019 03:34:50 +0000
Message-ID: <56555.rc261470226@nixpkgs.nixlore.dev>
In-Reply-To: <56555.r209415935@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.r209415935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r261470226
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/compiler-rt.nix b/pkgs/development/compilers/llvm/7/compiler-rt.nix
> @@ -55,6 +57,11 @@ stdenv.mkDerivation rec {
>      ln -s $out/lib/*/cclang_rt.crtend-*.o $out/lib/linux/crtend.o
>      ln -s $out/lib/*/clang_rt.crtbegin_shared-*.o $out/lib/linux/crtbeginS.o
>      ln -s $out/lib/*/clang_rt.crtend_shared-*.o $out/lib/linux/crtendS.o
> +  '' + stdenv.lib.optionalString stdenv.hostPlatform.isWasm ''
> +    for f in crtbegin crtend crtbeginS crtendS; do
> +      touch $f.c
> +      $CC -c -o $out/lib/$f.o $f.c
> +    done

This was a horrible hack when I did it :P Any ideas on making this not horrible?
