From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Mon, 15 Apr 2019 16:12:00 +0000
Message-ID: <56555.rc275437325@nixpkgs.nixlore.dev>
In-Reply-To: <56555.rc275134983@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.rc275134983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r275437325
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/libc++abi.nix b/pkgs/development/compilers/llvm/8/libc++abi.nix
> @@ -1,18 +1,26 @@
> [...]
> -  buildInputs = stdenv.lib.optional (!stdenv.isDarwin && !stdenv.isFreeBSD) libunwind;
> +  buildInputs = stdenv.lib.optional (!stdenv.isDarwin && !stdenv.isFreeBSD && !stdenv.hostPlatform.isWasm) libunwind;
>  
>    cmakeFlags = stdenv.lib.optionals (stdenv.hostPlatform.useLLVM or false) [
>      "-DLLVM_ENABLE_LIBCXX=ON"
>      "-DLIBCXXABI_USE_LLVM_UNWINDER=ON"
> +  ] ++ stdenv.lib.optionals stdenv.hostPlatform.isWasm [
> +    "-DUNIX=ON"

Yes agreed. WASI is better than Unix! (But if/when we add CloudABI and/or fucshia we may want to abstract over the cap-safe nature of those syscall interfaces.)
