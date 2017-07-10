From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library builds via cabal but not via nix
Date: Mon, 10 Jul 2017 18:05:36 +0000
Message-ID: <27170.c314187163@nixpkgs.nixlore.dev>
In-Reply-To: <27170@nixpkgs.nixlore.dev>
References: <27170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27170#issuecomment-314187163
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I can do

```
[nix-shell]$ ghci -isrc/Examples
GHCi, version 8.0.2: http://www.haskell.org/ghc/  :? for help
Prelude> :l src/Examples/TestChart.hs
[1 of 2] Compiling FakeData         ( src/Examples/FakeData.hs, interpreted )
[2 of 2] Compiling Main             ( src/Examples/TestChart.hs, interpreted )

src/Examples/TestChart.hs:67:1: warning: [-Wunused-top-binds]
    Defined but not used: ‘displayHeader’
Ok, modules loaded: FakeData, Main.
*Main> main
```

So `ghci` succeeds where `ghc` fails :( So at the moment I can work round the problem.
