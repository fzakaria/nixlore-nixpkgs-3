From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test for packages from hackage do not pass
Date: Fri, 03 Jun 2016 10:48:35 +0000
Message-ID: <15952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15952
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I install some haskell packages that have tests, often some or all of test failed

e. g. for `intero`
```
Linking dist/build/intero-test/intero-test ...
running tests
Running 1 test suites...
Test suite intero-test: RUNNING...

Arguments parser
  :type-at "Foo Bar.hs" 1 1 1 1 FAILED [1]
  :type-at FAILED [2]
Basics
  :t 1 FAILED [3]
  :i Nothing FAILED [4]
  :k Just FAILED [5]
Load
  :l X.hs FAILED [6]
  :l NonExistent.hs FAILED [7]
Types
  :type-at X.hs 1 1 1 1 x -- Char FAILED [8]
  :type-at X.hs 1 1 1 1 -- Char (string omitted) FAILED [9]
  :type-at X.hs 1 1 1 1 x -- [Char] FAILED [10]
  :type-at X.hs 1 11 1 12 x -- [Char] FAILED [11]
  :type-at X.hs 1 11 1 12 y -- [Char] (internal variable) FAILED [12]
  :type-at X.hs 1 1 1 1 f -- Num a => a FAILED [13]
  :type-at X.hs 1 1 1 1 x -- Char (oddly bounded selection) FAILED [14]
  :type-at half of 2 arguments within function call FAILED [15]
  :type-at funtion + half of its first argument FAILED [16]
  :type-at 2 arguments within a function call FAILED [17]
  :type-at 2 lines within a do bloc FAILED [18]
  :type-at part of a line within a do bloc (1) FAILED [19]
  :type-at part of a line within a do bloc (2) FAILED [20]
All Types
  :all-types FAILED [21]
Uses
  :uses X.hs 1 1 1 1 x -- from definition site FAILED [22]
  :uses X.hs 1 11 1 12 x -- from use site FAILED [23]
  :uses X.hs 1 5 1 6 id -- package definition FAILED [24]
  :uses X.hs 1 5 1 6 id -- shadowed package definition FAILED [25]
Definition location
  :loc-at X.hs 1 1 1 1 x -- from definition site FAILED [26]
  :loc-at X.hs 1 11 1 12 x -- from use site FAILED [27]
  :loc-at X.hs 1 11 1 12 x -- to function argument FAILED [28]
  :loc-at X.hs 1 11 1 12 x -- to pattern match FAILED [29]
Bytecode
  :set -fobject-code ; :l X.hs; :set -byte-code; :l X.hs FAILED [30]

Failures:

  src/test/Main.hs:345: 
  1) Arguments parser :type-at "Foo Bar.hs" 1 1 1 1
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:345: 
  2) Arguments parser :type-at
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:52: 
  3) Basics :t 1
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:53: 
  4) Basics :i Nothing
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:55: 
  5) Basics :k Just
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:61: 
  6) Load :l X.hs
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:72: 
  7) Load :l NonExistent.hs
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:103: 
  8) Types :type-at X.hs 1 1 1 1 x -- Char
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:105: 
  9) Types :type-at X.hs 1 1 1 1 -- Char (string omitted)
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:107: 
  10) Types :type-at X.hs 1 1 1 1 x -- [Char]
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:109: 
  11) Types :type-at X.hs 1 11 1 12 x -- [Char]
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:111: 
  12) Types :type-at X.hs 1 11 1 12 y -- [Char] (internal variable)
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:345: 
  13) Types :type-at X.hs 1 1 1 1 f -- Num a => a
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:345: 
  14) Types :type-at X.hs 1 1 1 1 x -- Char (oddly bounded selection)
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:345: 
  15) Types :type-at half of 2 arguments within function call
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:345: 
  16) Types :type-at funtion + half of its first argument
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:345: 
  17) Types :type-at 2 arguments within a function call
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:345: 
  18) Types :type-at 2 lines within a do bloc
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:345: 
  19) Types :type-at part of a line within a do bloc (1)
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:345: 
  20) Types :type-at part of a line within a do bloc (2)
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:155: 
  21) All Types :all-types
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:175: 
  22) Uses :uses X.hs 1 1 1 1 x -- from definition site
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:181: 
  23) Uses :uses X.hs 1 11 1 12 x -- from use site
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:185: 
  24) Uses :uses X.hs 1 5 1 6 id -- package definition
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:189: 
  25) Uses :uses X.hs 1 5 1 6 id -- shadowed package definition
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:200: 
  26) Definition location :loc-at X.hs 1 1 1 1 x -- from definition site
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:204: 
  27) Definition location :loc-at X.hs 1 11 1 12 x -- from use site
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:208: 
  28) Definition location :loc-at X.hs 1 11 1 12 x -- to function argument
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:212: 
  29) Definition location :loc-at X.hs 1 11 1 12 x -- to pattern match
       uncaught exception: ErrorCall (Couldn't launch intero process.)

  src/test/Main.hs:84: 
  30) Bytecode :set -fobject-code ; :l X.hs; :set -byte-code; :l X.hs
       uncaught exception: ErrorCall (Couldn't launch intero process.)

Randomized with seed 1075606128

Finished in 0.0219 seconds
30 examples, 30 failures
Test suite intero-test: FAIL
Test suite logged to: dist/test/intero-0.1.8-intero-test.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for ‘/nix/store/kzrr6wxkqncq205lwjfk1wh99znb5i9h-intero-0.1.8.drv’ failed with exit code 1
```
So I forced to install it like `(pkgs.haskell.lib.dontCheck intero)`. If I install same packages via `stack` into `stack` bundle, all tests pass.
### Steps to reproduce

try to install `intero`, any version.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
 $ nixos-version
16.09pre83955.cc41cb3 (Flounder)
 $ nix-env --version
nix-env (Nix) 1.11.2
 $ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre83955.cc41cb3"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15952
