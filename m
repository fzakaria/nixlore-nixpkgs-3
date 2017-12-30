From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.cabal-helper build failed on current master
Date: Sat, 30 Dec 2017 15:54:36 +0000
Message-ID: <32969.c354553137@nixpkgs.nixlore.dev>
In-Reply-To: <32969@nixpkgs.nixlore.dev>
References: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969#issuecomment-354553137
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [this issue](https://github.com/DanielG/ghc-mod/issues/909), I would have thought that this is rather related to cabal 2.0, but I don't understand it.

When I do the following steps, I can build it (manually) without errors:
```
cabal get cabal-helper
cd cabal-helper-0.7.3.0
cabal sandbox init
cabal install --only-dependencies
cabal build
```

So somehow when installing the derivation, the environment must be set up incorrectly somehow.
