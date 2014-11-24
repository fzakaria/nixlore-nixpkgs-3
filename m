From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing versions of libraries shipped with GHC is hard
Date: Mon, 24 Nov 2014 10:06:17 +0000
Message-ID: <5099.c64172659@nixpkgs.nixlore.dev>
In-Reply-To: <5099@nixpkgs.nixlore.dev>
References: <5099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5099#issuecomment-64172659
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workflow with `cabal sandbox` (for sake of reproduction):

```
> nix-shell --pure -p haskellPackages.ghc haskellPackages.cabalInstall
.....
> cabal sandbox init
> cabal install --dependencies-only
> cabal build
```

Upd: maybe the warning is here but silenced by some default Cabal options, so I don't see it?
