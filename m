From: "sunfishcode" <sunfishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Sat, 13 Apr 2019 21:32:51 +0000
Message-ID: <56555.rc275133192@nixpkgs.nixlore.dev>
In-Reply-To: <56555.patch.9044f57d183d@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.patch.9044f57d183d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r275133192
X-GitHub-Login: sunfishcode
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

Since you appear to have the `undefined-symbols.txt` list above wired up, it's not obvious what you need --allow-undefined for here.
