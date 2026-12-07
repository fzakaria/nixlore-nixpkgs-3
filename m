From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:29:50 +0000
Message-ID: <598757.rc4826019267@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.3ae6b4a55f48@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.3ae6b4a55f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826019267
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207132950.yliEgtzT0bh5du_2l1M8bxlJWdLecG33KB1mY9zX9lQ@z>

> diff --git a/pkgs/development/rocm-modules/10/hipblaslt/default.nix b/pkgs/development/rocm-modules/10/hipblaslt/default.nix
> @@ -184,23 +240,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DFETCHCONTENT_SOURCE_DIR_NANOBIND=${python3Packages.nanobind.src}"
> +    (lib.cmakeFeature "CMAKE_C_COMPILER" "amdclang")
> +    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${compiler}")
> +    (lib.cmakeFeature "BLIS_ROOT" "${amd-blis}")
> +    (lib.cmakeFeature "BLIS_LIB" "${amd-blis}/lib/libblis-mt.so")
> +    (lib.cmakeFeature "BLIS_INCLUDE_DIR" "${amd-blis}/include/blis/")
> +    (lib.cmakeFeature "BLA_PREFER_PKGCONFIG" "ON")
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NANOBIND" "${python3Packages.nanobind.src}")

Generally avoided dipping into modernizing packages as part of this PR.
