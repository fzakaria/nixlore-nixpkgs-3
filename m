From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.ghcide: Fix build
Date: Mon, 04 May 2020 01:26:48 +0000
Message-ID: <86659.rc419185801@nixpkgs.nixlore.dev>
In-Reply-To: <86659.patch.4363f710e383@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev> <86659.patch.4363f710e383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659#discussion_r419185801
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1440,6 +1440,27 @@ self: super: {
> [...]
> +    } {};
> +    haskell-lsp = super.callHackageDirect {
> +      pkg = "haskell-lsp";
> +      ver = "0.19.0.0";
> +      sha256 = "1v0r57g2dhradnjnvp40jmv5swawg9k3d735kj50dca1gbx66y0c";
> +    } {
> +      inherit haskell-lsp-types;
> +    };

I don't think `callHackageDirect` will work in nixpkgs because it uses IFD.

Alternatively, you can use `cabal2nix` to create a derivation for `haskell-lsp-types_0_19_0_0` and `haskell-lsp_0_19_0_0` by hand and throw it in `pkgs/development/haskell-modules/hackage-packages.nix`.

The `regex-tdfa` and `haddock-library` overrides look fine.
