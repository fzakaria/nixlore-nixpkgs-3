From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 23:10:37 +0000
Message-ID: <598757.rc4833422357@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4833422357
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207231037.WQmfscdj64uiXf3cLOuWeIzmDX3J63DwRWHPO1uRfVM@z>

> diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
> @@ -95,43 +98,56 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DENABLE_CLANG_CPP_CHECKS=OFF"
> -    "-DCMAKE_HIP_COMPILER_ROCM_ROOT=${clr}"
> +    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
> +    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
> +    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
> +    (lib.cmakeFeature "BUILD_DEV" "OFF")
> +    (lib.cmakeFeature "BUILD_MHA_LIB" "ON")
> +    (lib.cmakeFeature "ROCM_PATH" "${clr}")

```suggestion
    (lib.cmakeFeature "ROCM_PATH" clr.outPath)
```
(nit, to your liking)
