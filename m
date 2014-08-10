From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird ld failure on haskell-folds
Date: Sun, 10 Aug 2014 22:21:23 +0000
Message-ID: <3526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3526
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Building folds-0.6.2...
Preprocessing library folds-0.6.2...
[ 1 of 11] Compiling Data.Fold.Internal ( src/Data/Fold/Internal.hs, dist/build/Data/Fold/Internal.o )
[ 2 of 11] Compiling Data.Fold.Class  ( src/Data/Fold/Class.hs, dist/build/Data/Fold/Class.o )
[ 3 of 11] Compiling Data.Fold.L      ( src/Data/Fold/L.hs, dist/build/Data/Fold/L.o )
[ 4 of 11] Compiling Data.Fold.L'     ( src/Data/Fold/L'.hs, dist/build/Data/Fold/L'.o )
/tmp/nix-build-haskell-folds-ghc7.8.3-0.6.2-shared.drv-0/ghc303_0/ghc303_26.ldscript: file not recognized: File format not recognized
collect2: error: ld returned 1 exit status
```

http://hydra.cryp.to/build/164844/log/raw

Looking at the project's Travis-CI, it builds fine there (although fails on trying to test but that's a separate issue) so it might be our problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3526
