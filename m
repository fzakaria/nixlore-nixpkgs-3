From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulnix: broken build 1.7.1 on macos
Date: Sat, 08 Sep 2018 11:28:05 +0000
Message-ID: <46360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46360
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Master build seems to be broken due to missing python dependency:
```
uilder for '/nix/store/clyykklxyh65mqvjm107s3s3b8q3h520-python3.6-persistent-4.4.2.drv' failed with exit code 1; last 10 log lines:
      import manuel.capture
  ModuleNotFoundError: No module named 'manuel'
  ----------------------------------------------------------------------
  Ran 517 tests in 1.195s
  FAILED (errors=3)
  Test failed: <unittest.runner.TextTestResult run=517 errors=3 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=517 errors=3 failures=0>
cannot build derivation '/nix/store/zvpd30bz641804wmgacpi4hbbc8ymn1l-python3.6-ZODB-5.4.0.drv': 1 dependencies couldn't be built
building '/nix/store/1fsgng6q21g8x0w4srp9c7j6anpc0hhw-pythonTools.drv'...
cannot build derivation '/nix/store/f9lg48sr8x8fbhqfihbgpz8vidzam1fb-vulnix-1.7.1.drv': 1 dependencies couldn't be built
```
cc @ckauhaus

## Technical details
```
nix-info -m 
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-18.09pre149107.3878342ef02"`
 - nixpkgs: `/Users/USERNAME/projects/nix-config/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46360
