From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ormolu is broken
Date: Fri, 03 Jan 2020 11:02:51 +0000
Message-ID: <76638.c570541703@nixpkgs.nixlore.dev>
In-Reply-To: <76638@nixpkgs.nixlore.dev>
References: <76638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76638#issuecomment-570541703
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BrianHicks By default, for Haskell packages that are in the latest LTS, the hackage2nix stuff generates the latest version of each package (in addition to the version in LTS).

So right now we have both `haskellPackages.ghc-lib-parser` and `haskellPackages.ghc-lib-parser_8_8_1_20191204`.

If you want to get `ormolu` working, I recommend sending a PR to explicitly override it to use `haskellPackages.ghc-lib-parser_8_8_1_20191204`.

There are a lot of examples of doing this in `pkgs/development/haskell-modules/configuration-common.nix`.  (If you search through this file for `_`, you should find a few examples of these types of "newer" packages being used in overrides.)

Another good idea would be to try to persuade the Ormolu developers to get Ormolu into Stackage.
