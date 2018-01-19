From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 12:50:59 +0000
Message-ID: <34023.rc162613552@nixpkgs.nixlore.dev>
In-Reply-To: <34023.rc162586684@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.rc162586684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r162613552
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -0,0 +1,761 @@
> [...]
> +  jailbreak-cabal = pkgs.haskell.packages.ghc802.jailbreak-cabal;
> +
> +  # haddock: No input file(s).
> +  nats = dontHaddock super.nats;
> +  bytestring-builder = dontHaddock super.bytestring-builder;
> +
> +  # We have time 1.5
> +  aeson = disableCabalFlag super.aeson "old-locale";

Indeed.. I was planning to track a short one-liner explanation in the Elaborate Set of Bash Scripts, so that information is available.

Thank you!
