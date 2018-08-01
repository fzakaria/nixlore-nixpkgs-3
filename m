From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 17:55:16 +0000
Message-ID: <44308.rc206974703@nixpkgs.nixlore.dev>
In-Reply-To: <44308.rc206974356@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev> <44308.rc206974356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#discussion_r206974703
X-GitHub-Login: matthewbauer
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

llvm is being pulled in through jdk & mesa-noglu.
