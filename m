From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Mon, 20 Apr 2026 08:41:51 +0000
Message-ID: <511229.rc3109343191@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3109343191
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260420084151.K99h7byyaE2Y_SpiuUAajyn1UEoNAIcHjtuKwMXSp_0@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2247,7 +2259,14 @@ builtins.intersectAttrs super {
> [...]
> -  cpython = doJailbreak super.cpython;
> +  cpython = overrideCabal (drv: {
> +    buildTools = (drv.buildTools or [ ]) ++ drv.libraryPkgconfigDepends;
> +    jailbreak = true;
> +  }) super.cpython;
> +
> +  inline-python = overrideCabal (drv: {
> +    buildTools = (drv.buildTools or [ ]) ++ drv.libraryPkgconfigDepends;

Maybe add a comment what's going on here.
