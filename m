From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 11:12:03 +0000
Message-ID: <34023.rc162596053@nixpkgs.nixlore.dev>
In-Reply-To: <34023.rc162586684@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.rc162586684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r162596053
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

I've started with the `ghcHEAD` definition and extended that.  So I didn't really check the inherited old entries.

What do you think is the best way to go forward?
