From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: List of strings in binaryCachePublicKeys borks nix.conf
Date: Mon, 24 Apr 2017 21:43:16 +0000
Message-ID: <25193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25193
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`binaryCachePublicKeys` in `configuration.nix` looks deceptively like it takes a list of strings. However, if you do this with your public keys, it screws up `nix.conf`, making an illegal line. Since that file is in the read-only land, this is a pain in much butt. I recommend that either some assertions are made about `binaryCachePublicKeys` or its type be changed to just a string. Or it support multiple strings.

### Steps to reproduce
1. put more than one string in the list of strings in `binaryCachePublicKeys` in your `configuration.nix`.
1. `nixos-rebuild switch`
1. do any nixy thing, notice that now you can't because `nix.conf` is messed up.

If you want to fix it this works:
1. `sudo su`
1. `cp /etc/nix.conf /home/<user>/nix.conf`
1. fix the nix.conf file in the home folder
1. `export NIX_CONF_DIR=/home/<user>/`
1. `unset NIX_REMOTE`
1. make sure `configuration.nix` now only has one string in `binaryCachePublicKeys`
1. `nixos-rebuild switch`

## Technical details

* System: 17.03.873.0c041520c3 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.873.0c041520c3"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25193
