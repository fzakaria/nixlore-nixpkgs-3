From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flagsBefore: unbound variable when invoking makeWrapper function ?
Date: Wed, 28 Mar 2018 07:02:20 +0000
Message-ID: <37968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37968
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to use makeWrapper from home-manager
This line (basically `makeWrapper $orig $out --set XX toto`):
 https://github.com/teto/home-manager/blob/f52030fd38d482fb5014cca4c48ccde81a71c0fe/modules/programs/notmuch.nix#L104 
generates the error:
`/nix/store/b3q8ql3my0y3yyvyq06vsz09vnwa1viv-hook/nix-support/setup-hook: line 113: flagsBefore: unbound variable` which corresponds to:
https://github.com/NixOS/nixpkgs/blob/f4e32ecb4956b69f0d4584c1eb2a2c28fa7d1e0f/pkgs/build-support/setup-hooks/make-wrapper.sh#L113

The resulting wrapper istruncated because of the error but it has a zsh shebang `#! /run/current-system/sw/bin/zsh -e` so I wonder if the error is due to zsh or if on line 113 it shouldn't be "${flagsBefore:-}" instead ?

I tried to test it but changing make-wrapper lets nix rebuild everything


## Technical details
nixos-unstable 
- system: `"x86_64-linux"`
 - host os: `Linux 4.15.12, NixOS, 18.09.git.9d6626ae926M (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(teto): `"nixos-17.09.3159.c665fcca9e7, nixos-unstable-18.03pre130932.cc4677c36ee"`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee, nixos-unstable"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37968
