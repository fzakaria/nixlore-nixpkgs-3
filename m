From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Thu, 12 Dec 2019 00:29:39 +0000
Message-ID: <75449.rc356906061@nixpkgs.nixlore.dev>
In-Reply-To: <75449.rc356361205@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev> <75449.rc356361205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#discussion_r356906061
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

@turion thanks for the update.  I think there are two possibilities:

1. Get ghcide to release a new version that supports `haskell-lsp-0.18`, and then do as suggested above and send a PR to nixpkgs to override the version of `haskell-lsp` that the `ghcide` package uses.

2. Send a PR to nixpkgs that generates an older version of `haskell-lsp`.  You can do it by adding a line like https://github.com/NixOS/nixpkgs/blob/d0e512d6930490337a51f245f1827fa16ca01528/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2510 for `haskell-lsp == 0.17.0.0`

    When this gets merged in (and `hackage-packages.nix` gets regenerated), there will be a new `haskellPackages.haskell-lsp_0_17_0_0` generated.  You can then use this in an override for `ghcide` as described above.

Solution 1 would be easier for us (and better for the community).  However, it is more work for you, and we have to rely on the `ghcide` maintainers merging your PR quickly and making a new release.  If the `ghcide` maintainers aren't quick with responding to your PR and you get tired of waiting, let's go with solution 2.
