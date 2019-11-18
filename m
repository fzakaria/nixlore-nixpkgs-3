From: "complyue" <complyue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Mon, 18 Nov 2019 06:41:32 +0000
Message-ID: <73443.c554874900@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554874900
X-GitHub-Login: complyue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout all your understandings are right, I didn't expect renaming could be a problem at first , I still doubt it but the test result suggest that so far, my building not finished yet, will further confirm shortly later.

and sorry I couldn't express myself clearer, I'll try be simpler.

`nix-build` and `nix-env -iA` already worked earlier, I was just stuck at `cabal build` and `stack` build.

I did intend to override `pkgs.haskell.packages.ghc865` instead of using `callPackage`, I'll try your suggestion and see result. but I roughly remember I did similar, and the built haskell package within the package set uses `ghc865` instead of `ghc865ife` at runtime.

my final goal is to allow a user to install `hadui` with a simple command like `nix-env -iA hadui -f https://github.com/complyue/hadui/archive/0.1.0.0.tar.gz`. Hadui will call ghc at runtime, and it must find one built from the custom sdist.  Update: to be clearer - Hadui will use ghc-ife at runtime to dynamically compile & execute Haskell code from a underlying project (nix/cabal/stack).

Hadui works roughly like this: it provides an executable `hadui-dev`, this executable does not much on itself, will finally exec `stack ghci ... --ghci-options '-e ":frontend HaduiDev"'` after reading its cfg. `stack ghci ...` in turn finally exec `ghc --interactive ...` and pass control to `HaduiDev` the specified ghc frontend plugin defined by Hadui at https://github.com/complyue/hadui/blob/nix/hadui/src/HaduiDev.hs

GHCi's `:frontend` command is only supported by my experimental ghc branch, the frontend plugin mechanism of GHC is very mature, but only works in non-interactive modes. I'm proposing the interactive support to GHC with this ticket: https://gitlab.haskell.org/ghc/ghc/issues/17348
