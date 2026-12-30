From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 30 Dec 2026 08:35:46 +0000
Message-ID: <596488.rc5095933783@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5087573968@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5087573968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5095933783
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -194,41 +225,67 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeFeature "TUNE_CPU" "none")
> +    (lib.cmakeBool "RANGES_NATIVE" false)
>    ];
>  
> +  ninjaFlags = if isWindows then [ dll ] else null;
> +
>    strictDeps = true;
> +  __structuredAttrs = isWindows;

Changed to true for both Linux and Windows in the latest commit
