From: "sunfishcode" <sunfishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Sat, 13 Apr 2019 22:46:16 +0000
Message-ID: <56555.rc275134983@nixpkgs.nixlore.dev>
In-Reply-To: <56555.patch.a4cfd5000446@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.patch.a4cfd5000446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r275134983
X-GitHub-Login: sunfishcode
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

Strictly speaking, WASI is not Unix. Among other things, we don't predefine `__unix__` in clang's wasm32-unknown-wasi target. That said, this distinction isn't always relevant, so you're welcome to call it Unix in contexts where that's the practical thing to do.
