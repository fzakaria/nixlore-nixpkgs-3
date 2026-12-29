From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 15:23:25 +0000
Message-ID: <596488.rc5087573968@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5087573968
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229152325.qiqcziR_jtVy-eO3YGxuYX6L0KzP40ywzUysNAb4I-w@z>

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

why not just true? if we are gonna add it might as well do for linux too
