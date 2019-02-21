From: "artempyanykh" <artempyanykh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.packages.ghc822/844: Fix configuration and build of GHC822/844
Date: Thu, 21 Feb 2019 12:03:19 +0000
Message-ID: <55703.rc258898257@nixpkgs.nixlore.dev>
In-Reply-To: <55703.rc258809043@nixpkgs.nixlore.dev>
References: <55703@nixpkgs.nixlore.dev> <55703.rc258809043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55703#discussion_r258898257
X-GitHub-Login: artempyanykh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
> @@ -89,7 +116,24 @@ self: super: {
>    cabal2nix = super.cabal2nix.overrideScope (self: super: { Cabal = self.Cabal_2_2_0_1; });
>    cabal2spec = super.cabal2spec.overrideScope (self: super: { Cabal = self.Cabal_2_2_0_1; });
>    distribution-nixpkgs = super.distribution-nixpkgs.overrideScope (self: super: { Cabal = self.Cabal_2_2_0_1; });
> -  hackage-db_2_0_1 = super.hackage-db_2_0_1.overrideScope (self: super: { Cabal = self.Cabal_2_2_0_1; });
> +  hackage-db_2_0_1 = (self.callPackage

IDK what's the policy regarding keeping old version pinned derivations (and whether it's important to preserve them).

I assume that according to your comment about Cabal_1_x, no one cares about these, so I just removed them. Let me know if something other is desired.
