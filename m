From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 15:23:14 +0000
Message-ID: <596488.rc5087572102@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5087572102
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229152314.GF7PB8CDsfcF1a16UzsPnmNAm_lp9l0st2RCAQL5sQk@z>

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -194,41 +225,67 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "ENABLE_ASSERTIONS" false)
> +    (lib.cmakeBool "ENABLE_JEMALLOC_GLIBC_ALLOC" false)
> +    (lib.cmakeFeature "TUNE_ARCH" "generic")
> +    (lib.cmakeFeature "TUNE_CPU" "none")
> +    (lib.cmakeBool "RANGES_NATIVE" false)
>    ];
>  
> +  ninjaFlags = if isWindows then [ dll ] else null;

why not lib.optional isWindows dll?
