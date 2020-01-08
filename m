From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of sha1 for fixed-output derivations in nixpkgs
Date: Wed, 08 Jan 2020 03:25:13 +0000
Message-ID: <77238.c571874834@nixpkgs.nixlore.dev>
In-Reply-To: <77238@nixpkgs.nixlore.dev>
References: <77238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77238#issuecomment-571874834
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Thanks for looking into this. I think these types of security related fixes are important!

I was wondering how you determined the list of files using sha1?

I wanted to fix the haskell-related files (`pkgs/development/haskell-modules/configuration-common.nix` and `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`), so I grepped through the files looking for the strings `sha1` and `hash`, but I couldn't find anything suspicious.  Also `configuration-hackage2nix.yaml` doesn't appear to have any hashes at all.
