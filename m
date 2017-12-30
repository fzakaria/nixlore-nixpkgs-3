From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.cabal-helper build failed on current master
Date: Sat, 30 Dec 2017 21:38:35 +0000
Message-ID: <32969.c354569762@nixpkgs.nixlore.dev>
In-Reply-To: <32969@nixpkgs.nixlore.dev>
References: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969#issuecomment-354569762
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the problem is that nix doesn't really invoke cabal to build the package. I.e., try the following:

```
nix-shell -p haskell.compiler.ghc821
cabal get cabal-helper
cd cabal-helper-0.7.3.0
ghc Setup.hs
```
This will fail with the same error, since ghc doesn't care about the `Cabal` library version.
