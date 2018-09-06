From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficult to override the `Cabal` version used for setup.hs
Date: Thu, 06 Sep 2018 18:58:02 +0000
Message-ID: <46166.c419205040@nixpkgs.nixlore.dev>
In-Reply-To: <46166@nixpkgs.nixlore.dev>
References: <46166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46166#issuecomment-419205040
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're right that this won't fix it 100% but I think it would make it possible to pretty easily override the Cabal version used in the generic builder. ```-no-global-package-db``` should make it possible to just add your custom mkDerivation that always add this:

```
self: super: {
  mkDerivation = args: super.mkDerivation (args // {
    setupHaskellDepends = (args.setupHaskellDepends or []) ++ Cabal_2_4_0_0;
  });
}
```

You just have to ensure that the right Cabal is pulled in (something that I think would have to be addressed in that PR I mentioned).
