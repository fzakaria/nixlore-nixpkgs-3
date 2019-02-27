From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DFHack cannot initialize Ruby plugin
Date: Wed, 27 Feb 2019 21:13:17 +0000
Message-ID: <56485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56485
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

DFHack as of `0.44.12-r11` reports `Cannot initialize ruby plugin: failed to load ruby library`. This means that no plugins that require ruby, (e.g. `digfort`), can be run. 

Note that this is not a case of Ruby being missing on the host machine. There is an included library which is not being installed. For some reason it has been turned off [here](https://github.com/NixOS/nixpkgs/blob/24156c64b4286c981dd387844d0b3b8da976a25e/pkgs/games/dwarf-fortress/dfhack/skip-ruby.patch).

### Steps to reproduce

Install `dfhack` or `dwarf-fortress-full` from the unstable branch. Run `dfhack`. Note the ruby warning. Note that no ruby plugins may be used.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.19, NixOS, 18.03.133402.cb0e20d6db9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-18.03.133402.cb0e20d6db9, unstable-19.09pre170705.1233c8d9e9b"`
 - channels(matt): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56485
