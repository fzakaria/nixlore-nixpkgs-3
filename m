From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 10:48:22 +0000
Message-ID: <511229.rc3106701454@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3106701454
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260419104822.7wur4v1ou7LrUHlSYrmRQrcJ6eybcj2BFz2qEESJEtg@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2247,7 +2260,9 @@ builtins.intersectAttrs super {
>        );
>  
>    # Upper bounds of text and bytestring too strict: https://github.com/zsedem/haskell-cpython/pull/24
> -  cpython = doJailbreak super.cpython;
> +  cpython = doJailbreak (addBuildTool pkgs.python3 super.cpython);
> +
> +  inline-python = addBuildTool pkgs.python3 super.inline-python;

Maybe it would be better to reuse `libraryPkgconfigDepends` here, so they don't get out of sync.
