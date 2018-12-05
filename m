From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.flake8-future-import test fails
Date: Wed, 05 Dec 2018 23:30:11 +0000
Message-ID: <51593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51593
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```nix-build -A python3Packages.flake8-future-import $(pwd)``` on latest unstable:
```
======================================================================
FAIL: test_annotations (test_flake8_future_import.TestFeatures)
Verify the feature versions.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test_flake8_future_import.py", line 310, in test
    self.assertIn(feat_name, flake8_future_import.FEATURES)
AssertionError: 'annotations' not found in {'division': Feature(index=0, name='division', optional=(2, 2, 0), mandatory=(3, 0, 0)), 'absolute_import': Feature(index=1, name='absolute_import', optional=(2,
5, 0), mandatory=(3, 0, 0)), 'with_statement': Feature(index=2, name='with_statement', optional=(2, 5, 0), mandatory=(2, 6, 0)), 'print_function': Feature(index=3, name='print_function', optional=(2, 6, 0), mandatory=(3, 0, 0)), 'unicode_literals': Feature(index=4, name='unicode_literals', optional=(2, 6, 0), mandatory=(3, 0, 0)), 'generator_stop': Feature(index=5, name='generator_stop', optional=(3, 5, 0), mandatory=(3, 7, 0)), 'nested_scopes': Feature(index=6, name='nested_scopes', optional=(2, 1, 0), mandatory=(2, 2, 0)), 'generators': Feature(index=7, name='generators', optional=(2, 2, 0), mandatory=(2,
3, 0))}

----------------------------------------------------------------------
Ran 15 tests in 0.013s

FAILED (failures=1, skipped=1)
Test failed: <unittest.runner.TextTestResult run=15 errors=0 failures=1>
File "badsyntax_future3" not found.
File "badsyntax_future4" not found.
File "badsyntax_future5" not found.
File "badsyntax_future6" not found.
File "badsyntax_future7" not found.
File "badsyntax_future8" not found.
File "badsyntax_future9" not found.
File "badsyntax_future10" not found.
error: Test failed: <unittest.runner.TextTestResult run=15 errors=0 failures=1>
builder for '/nix/store/0bl7sjyimdsawpnnkvahinr0hmylpzsn-python3.7-flake8-future-import-0.4.5.drv' failed with exit code 1
error: build of '/nix/store/0bl7sjyimdsawpnnkvahinr0hmylpzsn-python3.7-flake8-future-import-0.4.5.drv' failed
```
Cc: @dotlambda

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2, NixOS, 19.03.git.89b1f3dc9f9M (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51593
