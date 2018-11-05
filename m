From: "GallagherCommaJack" <GallagherCommaJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: new version of base-compat breaks cryptol build
Date: Mon, 05 Nov 2018 20:55:34 +0000
Message-ID: <49804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49804
X-GitHub-Login: GallagherCommaJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cryptol 2.6.0 from Hackage requires base-compat < 0.10, but the latest version of base-compat is 0.10.
Note this isn't required for the latest version of Cryptol on github, which has updated the requirement to base-compat < 0.11.

I've tried building on both 18.09 and unstable, both have the same issue since they include base-compat 0.10 but build Cryptol from Hackage.

### Steps to reproduce

`nix-env -i cryptol`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(jack): `"nixpkgs-19.03pre157897.c9e13806267"`
 - channels(root): `"nixos-18.09.1195.bf7930d582b"`
 - nixpkgs: `/home/jack/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49804
