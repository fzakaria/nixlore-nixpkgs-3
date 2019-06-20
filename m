From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set taffybar version for now
Date: Thu, 20 Jun 2019 09:09:04 +0000
Message-ID: <63558.rc295714756@nixpkgs.nixlore.dev>
In-Reply-To: <63558.patch.5f79cad206f3@nixpkgs.nixlore.dev>
References: <63558@nixpkgs.nixlore.dev> <63558.patch.5f79cad206f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63558#discussion_r295714756
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -828,7 +828,10 @@ default-package-overrides:
>    - ghost-buster ==0.1.1.0
>    - gi-atk ==2.0.18
>    - gi-cairo ==1.0.17
> +  - gi-dbusmenu ==0.4.4

You must insert those constraints before the `# LTS Haskell 13.26` comment, otherwise you changes will be lost the next time https://github.com/NixOS/cabal2nix/blob/master/update-stackage.sh runs to update the Stackage version set.
