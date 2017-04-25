From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix cross compilation of LLVM-3.9
Date: Tue, 25 Apr 2017 20:14:57 +0000
Message-ID: <25218.rc113298669@nixpkgs.nixlore.dev>
In-Reply-To: <25218.patch.ad778a64d7c8@nixpkgs.nixlore.dev>
References: <25218@nixpkgs.nixlore.dev> <25218.patch.ad778a64d7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25218#discussion_r113298669
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.9/llvm.nix b/pkgs/development/compilers/llvm/3.9/llvm.nix
> @@ -88,6 +97,9 @@ in stdenv.mkDerivation rec {
>      ++ stdenv.lib.optionals (isDarwin) [
>      "-DLLVM_ENABLE_LIBCXX=ON"
>      "-DCAN_TARGET_i386=false"
> +  ] ++ stdenv.lib.optionals (buildPlatform != hostPlatform) [
> +    "-DCMAKE_CROSSCOMPILING=True"

Hmm, this is a general cmake thing? This could be generalized to be so added for all derivations with `cmakeFlags` I suppose.
