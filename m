From: "fredlebel" <fredlebel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't upgrade from 17.03
Date: Mon, 27 Aug 2018 21:10:50 +0000
Message-ID: <45685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45685
X-GitHub-Login: fredlebel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to upgrade from 17.03 results in a syntax error.  Tried channel for 18.03 and 18.09pre.


### Steps to reproduce
```
# nix-channel --list
warning: unknown setting 'signed-binary-caches'
nixos https://nixos.org/channels/nixos-unstable
```

```
# nixos-rebuild switch
error: syntax error, unexpected $undefined, expecting IND_STR or DOLLAR_CURLY or IND_STRING_CLOSE, at /nix/store/sn2zf3alwfs7v0pks1plz0wv5h9xmr3j-nixos-18.09pre149415.8395f9aa85e/nixos/pkgs/build-support/fetchpatch/default.nix:42:40
(use ‘--show-trace’ to show detailed location information)
building Nix...
error: syntax error, unexpected $undefined, expecting IND_STR or DOLLAR_CURLY or IND_STRING_CLOSE, at /nix/store/sn2zf3alwfs7v0pks1plz0wv5h9xmr3j-nixos-18.09pre149415.8395f9aa85e/nixos/pkgs/build-support/fetchpatch/default.nix:42:40
(use ‘--show-trace’ to show detailed location information)
error: syntax error, unexpected $undefined, expecting IND_STR or DOLLAR_CURLY or IND_STRING_CLOSE, at /nix/store/sn2zf3alwfs7v0pks1plz0wv5h9xmr3j-nixos-18.09pre149415.8395f9aa85e/nixos/pkgs/build-support/fetchpatch/default.nix:42:40
(use ‘--show-trace’ to show detailed location information)
/tmp/nixos-rebuild.vQtPP6/nix
building the system configuration...
error: syntax error, unexpected $undefined, expecting IND_STR or DOLLAR_CURLY or IND_STRING_CLOSE, at /nix/store/sn2zf3alwfs7v0pks1plz0wv5h9xmr3j-nixos-18.09pre149415.8395f9aa85e/nixos/pkgs/build-support/fetchpatch/default.nix:42:40
(use ‘--show-trace’ to show detailed location information)
```


## Technical details

```
# nix-shell -p nix-info --run "nix-info -m"
warning: unknown setting 'signed-binary-caches'
warning: unknown setting 'signed-binary-caches'
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.30, NixOS, 17.03.1264.9ed5dbafe3 (Gorilla)`
 - multi-user?: `yes`
 - sandbox: `no`
warning: unknown setting 'signed-binary-caches'
 - version: `nix-env (Nix) 2.0.4`
warning: unknown setting 'signed-binary-caches'
 - channels(root): `"nixos-18.09pre149415.8395f9aa85e"`
warning: unknown setting 'signed-binary-caches'
 - channels(fred): `"mypkgs-18.09pre150352.7c826371c49"`
warning: unknown setting 'signed-binary-caches'
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45685
