From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 30 Dec 2026 14:31:03 +0000
Message-ID: <596488.rc5099171290@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5097843756@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5097843756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5099171290
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

5 mb savings? Someone else (not wine) might want to use the offline compiler and headers in the future. and like I said more code to disable it than to leave it in. that's mainly my rationale.
