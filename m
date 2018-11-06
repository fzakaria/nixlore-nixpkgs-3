From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellSrc2nix should not use substituters
Date: Tue, 06 Nov 2018 10:37:57 +0000
Message-ID: <49818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49818
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskellSrc2nix` is used by, among others, `callCabal2nix` and `developPackage`. By default it uses "substituters" and I'm convinced that's not a good idea.

The job done by `haskellSrc2nix` is simple: it reads a cabal file and generate a nix derivation based on this cabal file. Hence "substituters" may not improve the performance of the build.

On the other hand, this build is redone each time the content of the cabal file change and this triggers a new binary cache query. Most of the time, this is a cache miss and the build is done locally.

However, when developing without internet connection, each change to a cabal file will result on a long cycle of fetch failure / retry.

Actually, the `haskellSrc2nix` function uses `preferLocalBuild`, see: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/make-package-set.nix#L127 and I'm convinced that it was set on purpose to avoid the issue I'm describing. But I'm convinced that the original author should have been used `allowSubstitutes` instead due to a documentation issues, see https://github.com/NixOS/nix/issues/1378 and https://github.com/NixOS/nix/issues/2379 .

### Steps to reproduce

```
# clone any haskell project which uses `developPackage`
git clone https://github.com/guibou/PyF
cd PyF
nix-shell

# disable internet connection!

# change anything irrelevant in the `.cabal` file, such as author name
nix-shell

# Failure.
```

## Proposed change

- replace `preferLocalBuild = true` to `allowSubstitutes = false` in `haskellSrc2nix`.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0, NixOS, 19.03pre158041.179b8146e66 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre158041.179b8146e66"`
 - channels(guillaume): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49818
