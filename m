From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.ghcide: Fix build
Date: Mon, 04 May 2020 11:36:46 +0000
Message-ID: <86659.rc419373535@nixpkgs.nixlore.dev>
In-Reply-To: <86659.rc419365757@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev> <86659.rc419365757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659#discussion_r419373535
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1440,6 +1440,21 @@ self: super: {
> [...]
> +  haskell-lsp_0_19_0_0 = super.haskell-lsp_0_19_0_0.override {
> +    haskell-lsp-types = super.haskell-lsp-types_0_19_0_0;
> +  };
> +
> +  # this will probably need to get updated with every ghcide update,
> +  # we need an override because ghcide is tracking haskell-lsp closely.
> +  ghcide = dontCheck (super.ghcide.override rec {
> +    haskell-lsp-types = super.haskell-lsp-types_0_19_0_0;

Since there are no overrides for lsp-types in the file, I didn‘t  think it was necessary. But yes, it makes sense, when the package breaks and needs to overriden manually.
