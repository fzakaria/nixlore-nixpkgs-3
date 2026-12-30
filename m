From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 30 Dec 2026 12:11:41 +0000
Message-ID: <596488.rc5097843756@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5097843756
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230121141.rrzcZXzCtTxlXcCaRwbmIMnLdbmQkrvNoNufvQ6q_i4@z>

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -194,41 +224,59 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "ENABLE_LTO" false)
> +    # The default detects the build machine's CPU, which fails on macOS
> +    (lib.cmakeFeature "TUNE_CPU" "none")
>    ];
>  
> +  # Only the DLL, without FEXOfflineCompiler and the headers
> +  ninjaFlags = lib.optional isWindows "${dllDir}/all";
> +  installTargets = if isWindows then [ "${dllDir}/install" ] else null;

What's wrong with including the offline compiler and header? they build and install fine, it's more code to exclude them than to include them.
