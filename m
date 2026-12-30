From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 30 Dec 2026 14:37:09 +0000
Message-ID: <596488.rc5099239242@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5097843756@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5097843756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5099239242
X-GitHub-Login: reckenrode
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

Just building and installing the DLLs seems fine to me. I would use `lib.optionals` in both places though. `lib.optional` is a potential foot-gun. I wish we didn’t have it.
