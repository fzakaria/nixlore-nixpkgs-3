From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.vector: GHC hangs compiling test suite
Date: Tue, 25 Aug 2015 20:49:18 +0000
Message-ID: <9446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9446
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling `haskellPackages.vector` in latest HEAD (f3f85064610854728b2779b114965d3f1487df37), it gets as far as

```
[5 of 6] Compiling Tests.Vector     ( tests/Tests/Vector.hs, dist/build/vector-tests-O2/vector-tests-O2-tmp/Tests/Vector.dyn_o )

tests/Tests/Vector.hs:20:1: Warning:
    The import of ‘Data.Monoid’ is redundant
      except perhaps to import instances from ‘Data.Monoid’
    To import instances alone, use: import Data.Monoid()

tests/Tests/Vector.hs:405:5: Warning:
    Defined but not used: ‘limitUnfolds’

tests/Tests/Vector.hs:408:5: Warning:
    Defined but not used: ‘prop_unfoldr’

tests/Tests/Vector.hs:615:1: Warning:
    Defined but not used: ‘testBoolUnboxedVector’
```

and then GHC spins indefinitely while guzzling up to 8GB of memory.

May be related to #6259.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9446
