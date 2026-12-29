From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 16:12:19 +0000
Message-ID: <596488.rc5088110524@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5087572102@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5087572102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5088110524
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Make sense
