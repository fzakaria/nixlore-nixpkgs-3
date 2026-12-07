From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 23:07:02 +0000
Message-ID: <598757.rc4833387541@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4833387541
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207230702.VFcC3cczr9k6Ozck4598koI7vOqhfcOUKeHd_4XGjKE@z>

> diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
> @@ -95,43 +98,56 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DBUILD_MHA_LIB=ON"
> -    "-DROCM_PATH=${clr}"
> -    "-DENABLE_CLANG_CPP_CHECKS=OFF"
> -    "-DCMAKE_HIP_COMPILER_ROCM_ROOT=${clr}"
> +    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
> +    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
> +    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
> +    (lib.cmakeFeature "BUILD_DEV" "OFF")

```suggestion
    (lib.cmakeBool "BUILD_DEV" false)
```
