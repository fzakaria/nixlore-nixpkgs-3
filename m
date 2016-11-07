From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.purescript_0_10_1 build breaks at the test stage
Date: Mon, 07 Nov 2016 19:33:47 +0000
Message-ID: <20240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20240
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When i try to install purescript-0.10.1,
it wants to build it and falls (in the end)
with an error message —
<pre>tests: npm: callProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
Test suite tests: FAIL
Test suite logged to: dist/test/purescript-0.10.1-tests.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for ‘/nix/store/psa[...]r5kj-purescript-0.10.1.drv’ failed with exit code 1</pre>
I also tried to install nodejs before purescript as in
https://pr06lefs.wordpress.com/2015/01/11/get-started-with-purescript-on-nixos/
with approximately the same result.

Switched to unstable (17.03pre94694.fa4167c). Result is the same.

### Steps to reproduce

Just try to install haskellPackages.purescript_0_10_1

## Technical details

* System: (NixOS: `nixos-version`)
16.09.824.e4fb65a (Flounder)
17.03pre94694.fa4167c (Gorilla)

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4
nix-env (Nix) 1.11.4

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"16.09.940.8a5c376"
"17.03pre94694.fa4167c"

## Solution (i'm not sure)?...
Do we need something like
purescript_0_10_1 = dontCheck super.purescript_0_10_1;
in pkgs/development/haskell-modules/configuration-common.nix
to disable tests?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20240
