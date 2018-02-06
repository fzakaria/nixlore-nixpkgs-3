From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:31:44 +0000
Message-ID: <34645.rc166190689@nixpkgs.nixlore.dev>
In-Reply-To: <34645.r94226720@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.r94226720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166190689
X-GitHub-Login: Ericson2314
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

The target info is needed because we build compiler-rt with LLVM, right?
