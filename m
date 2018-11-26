From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell mkDerivation env attribute sucks in the source
Date: Mon, 26 Nov 2018 20:19:21 +0000
Message-ID: <51079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51079
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm using a setup based on the [nixpkgs manual haskell guide](https://nixos.org/nixpkgs/manual/#how-to-create-nix-builds-for-your-own-private-haskell-packages).  Since switching to the 18.09 package set, `nix-shell` now dumps my development directory to the store every time it is run.

This adds significant shell start up time and consumes a lot of unnecessary disk space by constant snapshotting my work.

I believe the issue is that the `env` attribute of the haskell `mkDerivation` function now sucks in the source specified in`mkDerivation`, which is set to `./.` by `cabal2nix .` when following the haskell development instructions in the nixpkgs manual.

### Steps to reproduce

Here is a small example of following the directions (where we are using `lub` to simulate our own package that we are developing)
```bash
wget -d http://hackage.haskell.org/package/lub-0.1.7/lub-0.1.7.tar.gz
tar xzf lub-0.1.7.tar.gz
cd lub-0.1.7
cabal2nix . > lub.nix
cat > default.nix <<"EOF"
nixpkgs ? import <nixpkgs> {}, compiler ? "ghc843" }:
nixpkgs.pkgs.haskell.packages.${compiler}.callPackage ./lub.nix { }
EOF
cat > shell.nix <<"EOF"
nixpkgs ? import <nixpkgs> {}, compiler ? "ghc843" }:
(import ./default.nix { inherit nixpkgs compiler; }).env
EOF
dd if=/dev/zero of=big bs=$((1024*1024)) count=500
nix-shell -I nixpkgs=/home/tyson/.nix-defexpr/channels/nixpkgs
```
```
warning: dumping very large path (> 256 MiB); this may run out of memory
```
## Technical details

Here is the requested info.  Note that the machine I'm currently on is 18.03, but I'm running against the 18.09 channel for the development that I'm currently doing.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.17, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(tyson): `"nixpkgs-18.09.1206.6d6e4e6b558"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51079
