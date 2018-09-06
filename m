From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficult to override the `Cabal` version used for setup.hs
Date: Thu, 06 Sep 2018 18:51:56 +0000
Message-ID: <46166.c419203102@nixpkgs.nixlore.dev>
In-Reply-To: <46166@nixpkgs.nixlore.dev>
References: <46166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46166#issuecomment-419203102
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this would make overlays work correctly in this case. Without a global package db, you should be able to override Cabal directly like:

```
self: super: {
  Cabal = super.Cabal_2_4_0_0;
}
```

Unfortunately, the flag to do this, ```-no-global-package-db``` is broken in Cabal apparently (https://github.com/haskell/cabal/issues/5445).
