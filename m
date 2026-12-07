From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:28:40 +0000
Message-ID: <598757.rc4826004953@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.3ae6b4a55f48@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.3ae6b4a55f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826004953
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207132840.YQQrFS45nxtux8_I_GmRUsf7ooy-tG_xHi6RK1RedHM@z>

> diff --git a/pkgs/development/rocm-modules/10/hipblaslt/default.nix b/pkgs/development/rocm-modules/10/hipblaslt/default.nix
> @@ -117,53 +138,88 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # memory foot print patches based on past work
>      # https://github.com/ROCm/rocm-libraries/pull/2073
> -    ./TensileCreateLibrary-refactor.patch
> -    ./Tensile-interning.patch
> +    ./0001-memory-usage-logging.patch
> +    ./0002-skip-compression-on-assembled_kernels.patch
> +    ./0003-intern-strings.patch
> +    ./0004-cache-parse-results.patch

Patches keep memory down to ~45-55 GB under the 64GB bar that keeps this locally build-able in theory. Splitting the build would avoid holding the 40GB+ of yaml files in memory as part of a full build.
