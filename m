From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Sat, 21 Apr 2018 14:06:09 +0000
Message-ID: <37254.c383298031@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#issuecomment-383298031
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill this does work *as-is* (I've used this to build `dhall-json` among others...). I did however get severely frustrated with the conditionals missing in `cabal2nix` generated cabal expressions. I did look into making `cabal2nix` generate better expressions, but learned that what I wanted was a bad fit for what cabal2nix does. And I don't want to disrupt any working solution in nix.

So I ended up writing [Cabal2Nix](https://github.com/angerman/Cabal2Nix), which really needs a better name. I now have [hackage.nix](https://github.com/angerman/hackage.nix), [stackage.nix](https://github.com/angerman/stackage.nix) as well as some glue code in [haskell.nix](https://github.com/angerman/haskell.nix).  This is pretty much work-in-progress. While it does allow me to build some trivial [hs-hello](https://github.com/angerman/Cabal2Nix.hs-hello) package, it is nowhere near polished yet, and will likely see some additional changes.

I believe it will provide a much better basis for cross compilation haskell packages.
