From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build many packages under haskell-ng.packages.ghc763
Date: Sun, 26 Apr 2015 23:57:26 +0000
Message-ID: <7583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7583
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti When I try to build with GHC 7.6.3 and HaskellNG, many packages fail with an error that looks like this:
```
Building HUnit-1.2.5.2...
Preprocessing library HUnit-1.2.5.2...
[1 of 5] Compiling Test.HUnit.Terminal ( Test/HUnit/Terminal.hs, dist/build/Test/HUnit/Terminal.o )
[2 of 5] Compiling Test.HUnit.Lang  ( Test/HUnit/Lang.hs, dist/build/Test/HUnit/Lang.o )
[3 of 5] Compiling Test.HUnit.Base  ( Test/HUnit/Base.hs, dist/build/Test/HUnit/Base.o )
[4 of 5] Compiling Test.HUnit.Text  ( Test/HUnit/Text.hs, dist/build/Test/HUnit/Text.o )
[5 of 5] Compiling Test.HUnit       ( Test/HUnit.hs, dist/build/Test/HUnit.o )
In-place registering HUnit-1.2.5.2...
running tests
Package has no test suites.
haddockPhase
Running Haddock for HUnit-1.2.5.2...
Running hscolour for HUnit-1.2.5.2...
Preprocessing library HUnit-1.2.5.2...
Preprocessing library HUnit-1.2.5.2...
Warning: The documentation for the following packages are not installed. No
links will be generated to these packages: rts-1.0

<no location info>:
    module `HUnit-1.2.5.2:Main' is defined in multiple files: dist/build/tmp-65532/Test/HUnit/Base.hs
                                                              dist/build/tmp-65532/Test/HUnit/Lang.hs
                                                              dist/build/tmp-65532/Test/HUnit/Terminal.hs
                                                              dist/build/tmp-65532/Test/HUnit/Text.hs
                                                              dist/build/tmp-65532/Test/HUnit.hs
```
Do you know what could be causing this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7583
