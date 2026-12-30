From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: 2026.3 -> 2026.4
Date: Wed, 30 Dec 2026 01:01:20 +0000
Message-ID: <607433.rc5093011322@nixpkgs.nixlore.dev>
In-Reply-To: <607433.rc5060580391@nixpkgs.nixlore.dev>
References: <607433@nixpkgs.nixlore.dev> <607433.rc5060580391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607433#discussion_r5093011322
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smlnj/package.nix b/pkgs/by-name/sm/smlnj/package.nix
> @@ -64,16 +64,16 @@ stdenv.mkDerivation {
> [...]
> +    ln -s ${finalAttrs.passthru.llvm}/bin/llvm-config     bin/llvm-config
> +    ln -s ${finalAttrs.passthru.llvm}/bin/llvm-config     $out/bin/llvm-config
> +    ln -s ${finalAttrs.passthru.llvm}/lib/libCFGCodeGen.a lib/libCFGCodeGen.a
> +    ln -s ${finalAttrs.passthru.llvm}/lib/libCFGCodeGen.a $out/lib/libCFGCodeGen.a
>  
>      ./build.sh -install $out
>  
> -    rm $out/bin/llvm-config $out/lib/libCFGCodeGen.a $out/bin/heap2exec

Yeah, heap2exec calls `llvm-config --system-libs`: this can be patched out though by using `substituteInPlace` with the result.
