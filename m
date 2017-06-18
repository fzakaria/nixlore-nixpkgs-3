From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-packages: ghc-syb-utils tests failing
Date: Sun, 18 Jun 2017 09:18:13 +0000
Message-ID: <26689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26689
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Regression test for this package fails:
```
running tests
Running 1 test suites...
Test suite regression-tests: RUNNING...

<no location info>: error:
    can't find file: /tmp/nix-build-ghc-syb-utils-0.2.3.1.drv-0/ghc-syb-utils-0.2.3.1/test/test-cases/GithubIssue9.hs
Test suite regression-tests: FAIL
Test suite logged to: dist/test/ghc-syb-utils-0.2.3.1-regression-tests.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for ‘/nix/store/aj4rkxv1iwsna463cwjj8v7pihj5sdyx-ghc-syb-utils-0.2.3.1.drv’ failed with exit code 1
error: build of ‘/nix/store/aj4rkxv1iwsna463cwjj8v7pihj5sdyx-ghc-syb-utils-0.2.3.1.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
### Steps to reproduce
On nixos-unstable:

nix-shell -p haskellPackages.ghc-syb-utils

## Technical details

* System: 17.09pre109180.0d4431cfe9 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: 17.09pre109180.0d4431cfe9
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26689
