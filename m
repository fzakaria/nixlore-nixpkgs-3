From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `$out` Empty when stdenv `name` Includes Question Mark
Date: Thu, 17 Jan 2019 18:29:39 +0000
Message-ID: <54199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54199
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Question mark in package name causes `$out` to be empty. This does not occur for plus symbol or equals sign.

### Steps to reproduce
```
{ stdenv }:
stdenv.mkDerivation {
  name = "a?c";
  src = ./.;
  installPhase =
  ''
  mkdir -p $out/bin/
  '';
}
```
Results in `mkdir: missing operand`, as `$out/bin/` turns into nothing (I don't know why `$out` also removes `/bin/`).

## Technical details
`nix-shell -p nix-info --run "nix-info -m"`
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.86, NixOS, 19.03pre166449.be445a9074f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(<username>): `""`
 - channels(root): `"nixos-19.03pre166449.be445a9074f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54199
