From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Wed, 11 Dec 2019 01:17:42 +0000
Message-ID: <75449.rc356361837@nixpkgs.nixlore.dev>
In-Reply-To: <75449.rc356361205@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev> <75449.rc356361205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#discussion_r356361837
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -865,8 +865,8 @@ default-package-overrides:
>    - haskell-gi-base ==0.23.0
>    - haskell-gi-overloading ==1.0
>    - haskell-lexer ==1.0.2
> -  - haskell-lsp ==0.15.0.0
> -  - haskell-lsp-types ==0.15.0.0
> +  - haskell-lsp ==0.17.0.0
> +  - haskell-lsp-types ==0.17.0.0

> I suggest trying to override ghcide to use these two package versions and then jailbreaking the cabal file.

Oh, and let me know if this doesn't work.  There is a way to force `hackage2nix` to generate arbitrary package versions (so we could make it generate `haskellPackages.haskell-lsp_0_17_0_0` for `ghcide`).
