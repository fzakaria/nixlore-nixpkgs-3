From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.ghcide: Fix build
Date: Mon, 04 May 2020 11:19:34 +0000
Message-ID: <86659.rc419365757@nixpkgs.nixlore.dev>
In-Reply-To: <86659.patch.4363f710e383@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev> <86659.patch.4363f710e383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659#discussion_r419365757
X-GitHub-Login: cdepillabout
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

```suggestion
    haskell-lsp-types = self.haskell-lsp-types_0_19_0_0;
  };

  # this will probably need to get updated with every ghcide update,
  # we need an override because ghcide is tracking haskell-lsp closely.
  ghcide = dontCheck (super.ghcide.override rec {
    haskell-lsp-types = self.haskell-lsp-types_0_19_0_0;
```

In general, derivations that are being overriden need to come from `super`, and dependencies need to come from `self`.
