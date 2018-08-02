From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Thu, 02 Aug 2018 15:26:34 +0000
Message-ID: <44308.rc207270570@nixpkgs.nixlore.dev>
In-Reply-To: <44308.rc206974356@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev> <44308.rc206974356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#discussion_r207270570
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/llvm.nix b/pkgs/development/compilers/llvm/5/llvm.nix
> @@ -78,9 +78,9 @@ in stdenv.mkDerivation (rec {
>      "-DLLVM_ENABLE_FFI=ON"
>      "-DLLVM_ENABLE_RTTI=ON"
>  
> -    "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
> -    "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.targetPlatform.config}"
> -    "-DTARGET_TRIPLE=${stdenv.targetPlatform.config}"
> +    "-DLLVM_HOST_TRIPLE=${stdenv.buildPlatform.config}"

 - `LLVM_DEFAULT_TARGET_TRIPLE` is just the default. It would be the host for `ensureUnaffected`'s sake.
 - [`LLVM_TARGETS_TO_BUILD`](https://llvm.org/docs/CMake.html#llvm-specific-variables) we keep unset to build them all
 - `TARGET_TRIPLE` I don't even know whether it exists, or why we used it. @dtzWill can we remove it? `
