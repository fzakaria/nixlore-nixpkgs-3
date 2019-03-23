From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc8 can't cross-compile
Date: Sat, 23 Mar 2019 06:13:32 +0000
Message-ID: <58164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58164
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gcc's builder expects `EXTRA_TARGET_FLAGS` but the derivation is missing it for some reason. All other gcc versions seem to set it.


### Steps to reproduce

    $ nix run nixpkgs.pkgsCross.avr.buildPackages.gcc8
    /nix/store/p6x3fn92xg59j8azgki13v5h47z0w5js-builder.sh: line 125: EXTRA_TARGET_FLAGS:


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.12-arch1-1-ryzen, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.1`
 - channels(root): `"home-manager, nixpkgs-19.09pre170739.1a95a36dbf1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58164
