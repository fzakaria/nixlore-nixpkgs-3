From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.ghcide: Fix build
Date: Mon, 04 May 2020 08:57:01 +0000
Message-ID: <86659.rc419297049@nixpkgs.nixlore.dev>
In-Reply-To: <86659.rc419185801@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev> <86659.rc419185801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659#discussion_r419297049
X-GitHub-Login: maralorn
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

Thanks for the feedback. I guess I figured out that I also need to add it to extra-packages in the hackage2nix.yaml so that it does not get overriden.
