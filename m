From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test suite of Hasktags fails with GHC 8.4.2 and so I can't install it
Date: Fri, 25 May 2018 14:51:46 +0000
Message-ID: <41079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41079
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Test suite of Hasktags fails with GHC 8.4.2 and so I can't install it.

### Steps to reproduce
```
$ nix-shell -p haskell.packages.ghc842.hasktags
<...>
Running 1 test suites...
Test suite testsuite: RUNNING...
### Failure in: 6:16.hs:0:these were not found
tests/Test.hs:39
expected: ["t2","t3","t4","t5"]
 but got: []
Cases: 156  Tried: 156  Errors: 0  Failures: 1
Test suite testsuite: FAIL
Test suite logged to: dist/test/hasktags-0.70.1-testsuite.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/m10707l816lryx3rk4279jpa82mi1bbd-hasktags-0.70.1.drv' failed with exit code 1
error: build of '/nix/store/m10707l816lryx3rk4279jpa82mi1bbd-hasktags-0.70.1.drv' failed
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.42, NixOS, 18.09pre140682.5da85431fb1 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `"nixos-18.09pre140682.5da85431fb1"`
 - channels(mark): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41079
