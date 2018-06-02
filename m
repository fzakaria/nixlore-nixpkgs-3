From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use 0.7 version of stackage2nix
Date: Sat, 02 Jun 2018 12:48:54 +0000
Message-ID: <41391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41391
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

version 0.6.1 seems to be incompatible with Nixos-18.03, see https://github.com/typeable/stackage2nix/issues/59

### Steps to reproduce

Run `nix-env -f "<nixpkgs>" -i -A haskellPackages.stackage2nix`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
[kirill@qnixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.132545.c40fdcd26c2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(kirill): `""`
 - channels(root): `"nixos-18.03, nixpkgs-18.03pre123927.5be70c39f3e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```
There is a fix https://github.com/typeable/stackage2nix/pull/57 which was included in `stackage2nix-0.7.0` but nixos uses only 0.6.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41391
