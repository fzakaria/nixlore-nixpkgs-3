From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Tue, 16 Apr 2019 00:38:12 +0000
Message-ID: <56555.rc275592985@nixpkgs.nixlore.dev>
In-Reply-To: <56555.rc275134983@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.rc275134983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r275592985
X-GitHub-Login: matthewbauer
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

For reference, the same thing is done in wasi-sdk:

https://github.com/CraneStation/wasi-sdk/blob/master/Makefile#L123

We should upstream a patch to make this unnecessary though.
