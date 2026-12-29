From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 15:22:45 +0000
Message-ID: <596488.rc5087566858@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5087566858
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229152245.KookuGiN-acmdGbbd3GgXMczNwhPVDtd7M37p-43YjI@z>

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -251,6 +308,17 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ''
> +        runHook preInstall
> +        install -Dm644 -t $out/lib/wine/aarch64-windows Bin/lib${dll}.dll
> +        runHook postInstall
> +      ''
> +    else
> +      null;
> +

Why custom installPhase? default installPhase seems to work fine and it puts it directly into lib/ which I think is nicer/
