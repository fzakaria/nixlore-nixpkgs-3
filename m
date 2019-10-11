From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc844.Diff: build failed
Date: Fri, 11 Oct 2019 10:47:52 +0000
Message-ID: <70961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70961
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ nix-build '<nixpkgs>' -A haskell.packages.ghc844.Diff -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/master
these derivations will be built:
  /nix/store/kc94k53cnhd0mrzj5r6616br68caff1i-Diff-0.3.4.drv

.......

test/Test.hs:137:16: error:
    • Couldn't match expected type ‘Double’ with actual type ‘Bool’
    • In the first argument of ‘cover’, namely ‘(haskDiff == utilDiff)’
      In the expression: cover (haskDiff == utilDiff) 90 "exact match"
      In the expression:
        cover (haskDiff == utilDiff) 90 "exact match"
          $ classify
              (haskDiff == utilDiff)
              "exact match"
              (div ((length haskDiff) * 100) (length utilDiff) < 110)
    |
137 |     in  cover (haskDiff == utilDiff) 90 "exact match" $
    |                ^^^^^^^^^^^^^^^^^^^^

builder for '/nix/store/kc94k53cnhd0mrzj5r6616br68caff1i-Diff-0.3.4.drv' failed with exit code 1
error: build of '/nix/store/kc94k53cnhd0mrzj5r6616br68caff1i-Diff-0.3.4.drv' failed

```
My current workaround is `overrideCabal` with `doCheck = false` but this mean no binary cached, I have to rebuild lot's of haskell package dependencies (`hlint`, for example, take a very long time to build)

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70961
