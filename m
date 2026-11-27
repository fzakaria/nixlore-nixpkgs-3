From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{changelog-d,dconf2nix}: Propagate maintainers
Date: Fri, 27 Nov 2026 13:20:45 +0000
Message-ID: <594070.rc4719894000@nixpkgs.nixlore.dev>
In-Reply-To: <594070.patch.00b6dd510f3f@nixpkgs.nixlore.dev>
References: <594070@nixpkgs.nixlore.dev> <594070.patch.00b6dd510f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594070#discussion_r4719894000
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127132045.JM0R7nVZwEpoTH-b1uJCDwtPTyj34H81h3lwjiI8kkU@z>

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -22,9 +22,13 @@ in
> [...]
> -  changelog-d = self.callPackage ../misc/haskell/changelog-d { };
> +  changelog-d = haskellLib.overrideCabal (oldAttrs: {
> +    maintainers = (oldAttrs.maintainers or [ ]) ++ [ lib.maintainers.roberth ];
> +  }) (self.callPackage ../misc/haskell/changelog-d { });
>  
> -  dconf2nix = self.callPackage ../tools/haskell/dconf2nix/dconf2nix.nix { };
> +  dconf2nix = haskellLib.overrideCabal (oldAttrs: {
> +    maintainers = (oldAttrs.maintainers or [ ]) ++ [ lib.maintainers.gvolpe ];

I'm no longer the maintainer of this package, see: https://github.com/nix-community/dconf2nix/blob/dd1dacf17ed97be48d459e6c72524872fd0e6ab6/dconf2nix.cabal#L11

cc @jtojnar
