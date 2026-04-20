From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Mon, 20 Apr 2026 08:41:47 +0000
Message-ID: <511229.rc3109342732@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3109342732
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260420084147.nEOEpGpmNDBXIx5JpfKR2V0MqqIKcKqDSiSGCJZzl0E@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2247,7 +2259,14 @@ builtins.intersectAttrs super {
>        );
>  
>    # Upper bounds of text and bytestring too strict: https://github.com/zsedem/haskell-cpython/pull/24
> -  cpython = doJailbreak super.cpython;
> +  cpython = overrideCabal (drv: {
> +    buildTools = (drv.buildTools or [ ]) ++ drv.libraryPkgconfigDepends;

Maybe add a comment what's going on here.
