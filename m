From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {llvmPackages.{compiler-rt,libcxx,libunwind},windows.mingw_w64}: enable ARM64X
Date: Thu, 10 Dec 2026 11:49:21 +0000
Message-ID: <599956.rc4871800891@nixpkgs.nixlore.dev>
In-Reply-To: <599956.patch.809571000260@nixpkgs.nixlore.dev>
References: <599956@nixpkgs.nixlore.dev> <599956.patch.809571000260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599956#discussion_r4871800891
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210114921.pVw2bKqFROtSQFdHeKZrFoTB8SZcjGOsPKpJpQIgxR0@z>

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -234,9 +251,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
>      (lib.cmakeBool "COMPILER_RT_BUILD_CTX_PROFILE" false)
>    ]
> +  # Build ARM64EC as ARM64X to support applications that want to build for ARM64X.
> +  ++ lib.optionals (stdenv.hostPlatform.isWindows && stdenv.hostPlatform.isEC) [
> +    (lib.cmakeFeature "CMAKE_ASM_FLAGS_INIT" "-marm64x")
> +    (lib.cmakeFeature "CMAKE_C_FLAGS_INIT" "-marm64x")
> +    (lib.cmakeFeature "CMAKE_CXX_FLAGS_INIT" "-marm64x")

Is a general case of these flags needed to be added to all programs or just specific programs? Because I am curious if these flags can just be added to the `setup-hook.sh` in cmake?
