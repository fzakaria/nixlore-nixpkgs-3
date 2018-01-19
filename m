From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 11:47:19 +0000
Message-ID: <34023.rc162602103@nixpkgs.nixlore.dev>
In-Reply-To: <34023.rc162586684@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.rc162586684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r162602103
X-GitHub-Login: peti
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

The problem is that we end up having a ton of overrides with no documentation, no ticket URLs, not explanation of why they exist ... so who is ever going to clean that up?

Personally, I'd start with an *empty* `configuration-ghc-8.4.x.nix` file and add only those overrides that I find are actually required. It's also a good idea to add comments every now and then to document why you're adding the overrides you do.
