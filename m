From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix cross compilation of LLVM-3.9
Date: Tue, 25 Apr 2017 22:26:40 +0000
Message-ID: <25218.rc113327025@nixpkgs.nixlore.dev>
In-Reply-To: <25218.rc113298669@nixpkgs.nixlore.dev>
References: <25218@nixpkgs.nixlore.dev> <25218.rc113298669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25218#discussion_r113327025
X-GitHub-Login: expipiplus1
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

Looks like it https://cmake.org/cmake/help/v3.0/variable/CMAKE_CROSSCOMPILING.html
