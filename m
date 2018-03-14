From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "With-packages" wrapper for GHC does not wrap Haddock
Date: Wed, 14 Mar 2018 09:50:07 +0000
Message-ID: <36976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36976
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We use `haskell.packages.ghc822.ghcWithPackages` which allows to add some packages to GHC installation so they are always visible. This works with `ghc`, `ghci`, `ghc-pkg`, but does not work for `haddock` because it's not wrapped, and so non-built-in packages are not visible to it.

### Steps to reproduce

Put the following in a file called `haddock-not-wrapped.nix`:
```nix
let nixpkgs = import <nixpkgs> {};
in

nixpkgs.buildEnv {
  name = "my-thing";
  paths = with nixpkgs; [
    (haskell.packages.ghc822.ghcWithPackages (p: with p; [
      base
      binary
      binary-orphans
    ]))
    bash
  ];
}
```
Then execute:
```
$ nix-env -if haddock-not-wrapped.nix
$ which haddock
/root/.nix-profile/bin/haddock
$ haddock --optghc -package --optghc base
$ echo $?
0
$ haddock --optghc -package --optghc binary-orphans
<command line>: cannot satisfy -package binary-orphans
    (use -v for more information)
$ echo $?
1
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.8-1-ARCH, Alpine Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.14`
 - channels(root): `"nixpkgs-18.03pre128481.1098c071e59"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36976
