From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc841.either doesn't build
Date: Sun, 25 Mar 2018 16:36:03 +0000
Message-ID: <37773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37773
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskell.packages.ghc841.either` doesn't build.

This seems to be caused by changes introduced by PR [#36727](https://github.com/NixOS/nixpkgs/pull/36727)

### Steps to reproduce

Calling `nix-shell -p haskell.packages.ghc841.either` results in 

    error: attribute 'either_5' missing, at /nix/store/26pqxpg5hg7z2b3rwaxsakslbnwdmags-nixos-18.09pre133621.56fb68dcef4/nixos/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix:72:12
    (use '--show-trace' to show detailed location information)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133621.56fb68dcef4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(chisui): `""`
 - channels(root): `"nixos-18.09pre133621.56fb68dcef4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37773
