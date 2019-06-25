From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fix haskellPackages.c2hsc tests: Cannot find executable '/usr/bin/gcc'
Date: Tue, 25 Jun 2019 08:52:45 +0000
Message-ID: <63764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63764
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

on nixos-unstable, all tests fail with the same error

```

  ./Data/C2Hsc.hs:76:21:
  126) sanity check processes smoke.h
       uncaught exception: ErrorCall
       Cannot find executable '/usr/bin/gcc'
       CallStack (from HasCallStack):
         error, called at ./Data/C2Hsc.hs:76:21 in c2hsc-0.7.1-3JuJhZH6Z289AkCUwvWCmG:Data.C2Hsc

  To rerun use: --match "/sanity check/processes smoke.h/"

Randomized with seed 1538989878

Finished in 0.0204 seconds
126 examples, 126 failures
Test suite test: FAIL
Test suite logged to: dist/test/c2hsc-0.7.1-test.log
0 of 1 test suites (0 of 1 test cases) passed.
note: keeping build directory '/tmp/nix-build-c2hsc-0.7.1.drv-1'
builder for '/nix/store/48scdj7crhfipy3v20cw9jc3qc9fxlrd-c2hsc-0.7.1.drv' failed with exit code 1
cannot build derivation '/nix/store/n5ybp0q7fxkpvaq1jvxcrb2aliifd69q-ghc-8.6.5-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n5ybp0q7fxkpvaq1jvxcrb2aliifd69q-ghc-8.6.5-with-packages.drv' failed
```

### Steps to reproduce
`nix build haskellPackages.c2hsc`


## Technical details
 current unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63764
