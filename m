From: "quetz" <quetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: foundation (haskell) fails to build on Darwin
Date: Sun, 24 Sep 2017 06:41:02 +0000
Message-ID: <29724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29724
X-GitHub-Login: quetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Haskell Foundation package is failing to build on Darwin. Package itself builds fine, but testing executable fails to find needed dynamic libraries.

### Steps to reproduce
``` nix-build '<nixpkgs>' -A haskellPackages.foundation```
Output:
```
[...snip...]
[15 of 15] Compiling Main             ( tests/Checks.hs, dist/build/check-foundation/check-foundation-tmp/Main.dyn_o )
Linking dist/build/check-foundation/check-foundation ...
running tests
Running 1 test suites...
Test suite check-foundation: RUNNING...
dyld: Library not loaded: @rpath/libHStemplate-haskell-2.11.1.0-ghc8.0.2.dylib
  Referenced from: /private/tmp/nix-build-foundation-0.0.15.drv-5/foundation-0.0.15/dist/build/check-foundation/check-foundation
  Reason: image not found
Test suite check-foundation: FAIL
Test suite logged to: dist/test/foundation-0.0.15-check-foundation.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for ‘/nix/store/67hs90sd6rb0axdf8la9xani5ypd4pg4-foundation-0.0.15.drv’ failed with exit code 1
error: build of ‘/nix/store/67hs90sd6rb0axdf8la9xani5ypd4pg4-foundation-0.0.15.drv’ failed
```
## Technical details

* System: Darwin (macOS 10.12.6)
* Nix version: 1.11.14
* Nixpkgs version: git commit 92513b8a41fc4d1d7863c803be9aa1f3746cef42
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29724
