From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpi4py fails test suite
Date: Tue, 01 Aug 2017 20:01:32 +0000
Message-ID: <27854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27854
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building the mpi4py Python 2.7 package fails its own test suite:
```
======================================================================
FAIL: testDL1 (test_dl.TestDL)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "test/test_dl.py", line 18, in testDL1
    self.assertTrue(handle != 0)
AssertionError: False is not true

----------------------------------------------------------------------
```
### Steps to reproduce

Evaluate:
```nix
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "foo";

  buildInputs = [
    (pkgs.python27.withPackages (packages: with packages; [
      mpi4py
    ]))
  ];
}
```
## Technical details

* System: 17.09pre110213.01c3847b9c
* Nix version: 1.11.11
* Nixpkgs version: 17.09pre110213.01c3847b9c
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27854
