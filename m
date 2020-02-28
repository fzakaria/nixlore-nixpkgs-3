From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MissingH & json: fix builds
Date: Fri, 28 Feb 2020 14:54:53 +0000
Message-ID: <81294.rc385739040@nixpkgs.nixlore.dev>
In-Reply-To: <81294.patch.9083cffb94bc@nixpkgs.nixlore.dev>
References: <81294@nixpkgs.nixlore.dev> <81294.patch.9083cffb94bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81294#discussion_r385739040
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -67,6 +67,8 @@ core-packages:
>  # comment saying "# LTS Haskell x.y". Any changes after that commend will be
>  # lost the next time `update-stackage.sh` runs.
>  default-package-overrides:
> +  # This was only intended for ghc-7.0.4, and has very old deps, one hidden behind a flag
> +  - MissingH ==1.4.2.0

I don't understand the purpose of this addition. We have `MissingH-1.4.2.1` by default. Why is version `1.4.2.0` superior? As far as I can tell, the older version does not compile with ghc-8.8.2 either: https://matrix.hackage.haskell.org/#/package/MissingH
