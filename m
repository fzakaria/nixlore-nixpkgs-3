From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 15:20:14 +0000
Message-ID: <34645.rc166335995@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166190689@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166190689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166335995
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/llvm.nix b/pkgs/development/compilers/llvm/4/llvm.nix
> @@ -110,6 +138,17 @@ in stdenv.mkDerivation (rec {
>    ++ stdenv.lib.optionals (isDarwin) [
>      "-DLLVM_ENABLE_LIBCXX=ON"
>      "-DCAN_TARGET_i386=false"
> +  ]
> +  ++ stdenv.lib.optionals crossCompiling [
> +    "-DCMAKE_CROSSCOMPILING=True"

I'm not sure, perhaps @bgamari can comment, I think he originally added this (or similar).

[LLVM cmake docs](https://llvm.org/docs/CMake.html) say this variable controls the what architecture is considered "native" for JIT.  So... should this be based on hostPlatform instead? Err....
