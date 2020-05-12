From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *-wrapper; Switch from `infixSalt` to `suffixSalt`
Date: Tue, 12 May 2020 22:38:33 +0000
Message-ID: <86166.rc424073587@nixpkgs.nixlore.dev>
In-Reply-To: <86166.rc423995401@nixpkgs.nixlore.dev>
References: <86166@nixpkgs.nixlore.dev> <86166.rc423995401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86166#discussion_r424073587
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -63,8 +63,10 @@ stdenv.mkDerivation rec {
>        --subst-var-by libc_lib ${lib.getLib stdenv.cc.libc}
>      substituteInPlace Modules/FindCxxTest.cmake \
>        --replace "$""{PYTHON_EXECUTABLE}" ${stdenv.shell}
> -    # BUILD_CC and BUILD_CXX are used to bootstrap cmake
> -    configureFlags="--parallel=''${NIX_BUILD_CORES:-1} CC=$BUILD_CC CXX=$BUILD_CXX $configureFlags"
> +  ''
> +  # CC_FOR_BUILD and CXX_FOR_BUILD are used to bootstrap cmake
> +  + ''

No, but I like making the comments not change the hashes, so there's no perverse incentive to not keep the docs up to date.
