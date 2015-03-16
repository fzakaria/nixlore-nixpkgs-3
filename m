From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: support for HaskellNG
Date: Mon, 16 Mar 2015 21:38:07 +0000
Message-ID: <6786.c81953361@nixpkgs.nixlore.dev>
In-Reply-To: <6786@nixpkgs.nixlore.dev>
References: <6786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6786#issuecomment-81953361
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, crap.

~~I just tried building ghcjs with  ghc 7.10.1-rc3, and the bundled Cabal either wasn't updated, or wasn't updated to a version late enough to include https://github.com/haskell/cabal/commit/3c0e6480d5057dd616457a0ac0458e60946c9849.~~

Cabal is up to date... The only explanation I can come up with is that @ryantrinkle's patch is necessary:

```
sed -i 's/HcPkg.useSingleFileDb = .*/HcPkg.useSingleFileDb = False/' libraries/Cabal/Cabal/Distribution/Simple/GHCJS.hs
```

I'll rebuild everything with that and see if it works out.
