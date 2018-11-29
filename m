From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Thu, 29 Nov 2018 12:03:11 +0000
Message-ID: <50866.rc237459624@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc237302114@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc237302114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r237459624
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/llvm.nix b/pkgs/development/compilers/llvm/7/llvm.nix
> @@ -78,11 +90,9 @@ in stdenv.mkDerivation (rec {
> [...]
>      "-DLLVM_ENABLE_RTTI=ON"
> -
>      "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
> -    "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
> -    "-DTARGET_TRIPLE=${stdenv.hostPlatform.config}"
> -
> +    "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.targetPlatform.config}"
> +    "-DLLVM_TARGETS_TO_BUILD=${llvmTarget stdenv.hostPlatform};${llvmTarget stdenv.targetPlatform}"

I will split this off into a different pull request: https://github.com/NixOS/nixpkgs/pull/51226
