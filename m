From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC 8.8.1 haskell package set refers to undefined variables
Date: Mon, 16 Sep 2019 07:32:35 +0000
Message-ID: <68879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68879
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The Haskell package set for GHC 8.8.1 refers to things in the configuration which don't exist.

**To Reproduce**
```
$ nix-shell -p '(import <unstable> {}).haskell.packages.ghc881.ghcWithPackages (hs: [ hs.comonad ])'
error: attribute 'cabal-doctest_1_0_7' missing
```
**Expected behavior**

For the example above, a shell is entered where `comonad` is usable.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.72, NixOS, 19.03.173481.8a30e242181 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173506.2dfae8e22fd, nixos-hardware, unstable-20.03pre193309.c4196cca9ac"`
 - channels(ollie): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68879
