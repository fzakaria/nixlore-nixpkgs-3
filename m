From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: 2026.3 -> 2026.4
Date: Sat, 26 Dec 2026 12:49:52 +0000
Message-ID: <607433.rc5060580391@nixpkgs.nixlore.dev>
In-Reply-To: <607433.patch.34bd758e55ec@nixpkgs.nixlore.dev>
References: <607433@nixpkgs.nixlore.dev> <607433.patch.34bd758e55ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607433#discussion_r5060580391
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

If this works now then it should be fine but I thought heap2exec looked for `llvm-config`, which we shouldn't be putting in the runtime closure.
