From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Fri, 01 May 2020 19:59:23 +0000
Message-ID: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have a system where normal user environment comes with a following limitations:
```
ulimit -a                                                                            
-t: cpu time (seconds)              unlimited
-f: file size (blocks)              unlimited
-d: data seg size (kbytes)          unlimited
-s: stack size (kbytes)             unlimited
-c: core file size (blocks)         0
-m: resident set size (kbytes)      unlimited
-u: processes                       1024
-n: file descriptors                4096
-l: locked-in-memory size (kbytes)  unlimited
-v: address space (kbytes)          8388608
-x: file locks                      unlimited
-i: pending signals                 1028239
-q: bytes in POSIX msg queues       819200
-e: max nice                        0
-r: max rt priority                 0
-N 15:                              unlimited
```
The builds of several haskell packages (e.g. `hedgehog`) fails with a failure during the `checkPhase`:
```
failed to create OS thread: Cannot allocate memory
```
**To Reproduce**

This can be also reproduced on NixOS 20.03 with following expressions:
```nix
with import <nixpkgs> {};

{
  # test/Test.hs:137:16: error:
  #     • Couldn't match expected type ‘Double’ with actual type ‘Bool’
  #     • In the first argument of ‘cover’, namely ‘(haskDiff == utilDiff)’
  #       In the expression: cover (haskDiff == utilDiff) 90 "exact match"
  #       In the expression:
  #         cover (haskDiff == utilDiff) 90 "exact match"
  #           $ classify
  #               (haskDiff == utilDiff)
  #               "exact match"
  #               (div ((length haskDiff) * 100) (length utilDiff) < 110)
  #     |
  # 137 |     in  cover (haskDiff == utilDiff) 90 "exact match" $
  #     |                ^^^^^^^^^^^^^^^^^^^^
  # 
  # builder for '/nix/store/r27mnlkwh4wi36rdvpi1jg1jp35z5pgd-Diff-0.3.4.drv' failed with exit code 1
  cachix_ghc844 = haskell.packages.ghc844.cachix;

  # Test suite test: RUNNING...
  # ━━━ Test.Hedgehog.Applicative ━━━
  #   ✓ prop_StateT_outside passed 100 tests.
  #   ✓ 1 succeeded.
  # ━━━ Test.Hedgehog.Confidence ━━━
  #   ✓ prop_with_confidence passed 300 tests.
  #     number == 1 33% ██████▋············· ✓ 20%
  # test: failed to create OS thread: Cannot allocate memory
  # Test suite test: FAIL
  # Test suite logged to: dist/test/hedgehog-1.0.2-test.log
  # 0 of 1 test suites (0 of 1 test cases) passed.
  # builder for '/nix/store/z5sn9pxvbasmzk1is39aka55jks2nsnq-hedgehog-1.0.2.drv' failed with exit code 1
  hedgehog_ghc865 = haskell.packages.ghc865.hedgehog.overrideAttrs (_: {
    preCheck = "ulimit -v 8388608"; # limit vram to 8gb
  });
  hedgehog_ghc865_disableLargeAddressSpace = (haskell.packages.ghc865.override {
    overrides = self: super: {
      ghc = super.ghc.override { disableLargeAddressSpace = true; };

      hedgehog = super.hedgehog.overrideAttrs (_: {
        preCheck = "ulimit -v 8388608"; # limit vram to 8gb
      });
    };
  }).hedgehog;
  hedgehog_ghc883 = haskell.packages.ghc883.hedgehog.overrideAttrs (_: {
    preCheck = "ulimit -v 8388608"; # limit vram to 8gb
  });

  # builder for '/nix/store/d7lj01v5pw0nwwwp53v05rm4djmkc622-constraints-0.10.1.drv' failed with exit code 1
  hedgehog_ghc8101 = haskell.packages.ghc8101.hedgehog.overrideAttrs (_: {
    preCheck = "ulimit -v 8388608"; # limit vram to 8gb
  });

  # builds, but cachix will fail to run beyond "cachix --help" (when starting several threads?)
  hedgehog_ghc865_limitstack = haskell.packages.ghc865.hedgehog.overrideAttrs (_: {
    preCheck = ''
      ulimit -v 8388608 # limit vram to 8gb
      ulimit -s 1024 # limit stack to 1mb
    '';
  });
}
```
**Expected behavior**

`cachix` and other packages build and work.

**Metadata**
```
% git rev-parse HEAD
10bfa0159c2f5941057420283adac2ed0ddc274e
```
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.09.git.cab6b019b17 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86496
