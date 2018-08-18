From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jqr rPackage error
Date: Sat, 18 Aug 2018 09:10:35 +0000
Message-ID: <45295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45295
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The compilation of jqr rPackage fails

### Steps to reproduce

Create a `default.nix`:
```
with import <nixpkgs> {};
let
  R-stuff = rWrapper.override{ packages = with rPackages; [ jqr ]; };
in stdenv.mkDerivation {
  name = "rtest";
  buildInputs = [ R-stuff ];
}
```
and `nix-shell`.

Result:
```
sh: ./configure: /bin/bash: bad interpreter: No such file or directory
ERROR: configuration failed for package 'jqr'
```
Some discussion here:
https://discourse.nixos.org/t/jqr-rpackage-error/685

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.56, NixOS, 18.03.133065.e42c07d78a1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133065.e42c07d78a1, nixos-unstable-18.09pre143771.a8c71037e04"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45295
