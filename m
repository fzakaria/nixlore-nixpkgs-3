From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RPostgres rPackage error
Date: Thu, 06 Sep 2018 21:01:53 +0000
Message-ID: <46208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46208
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The compilation of RPostgres rPackage fails.

### Steps to reproduce

Create a `shell.nix`:
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  rEnv = pkgs.rWrapper.override {
    packages = with pkgs.rPackages; [ RPostgres ];
  };

in with pkgs; mkShell {
  buildInputs = [ postgresql rEnv ];
}
```
and run `nix-shell`.

Result:
```
building '/nix/store/8ckwmk5ws5l94mzmqxf3xm6081alz69s-r-RPostgres-1.1.1.drv'...
...
* installing *source* package 'RPostgres' ...
** package 'RPostgres' successfully unpacked and MD5 sums checked
Using PKG_CFLAGS=
Using PKG_LIBS=-lpq
------------------------- ANTICONF ERROR ---------------------------
Configuration failed because libpq was not found. Try installing:
 * deb: libpq-dev (Debian, Ubuntu, etc)
 * rpm: postgresql-devel (Fedora, EPEL)
 * rpm: postgreql8-devel, psstgresql92-devel, postgresql93-devel, or postgresql94-devel (Amazon Linux)
 * csw: postgresql_dev (Solaris)
 * brew: libpq (OSX)
If libpq is already installed, check that either:
(i)  'pkg-config' is in your PATH AND PKG_CONFIG_PATH contains
     a libpq.pc file; or
(ii) 'pg_config' is in your PATH.
```
I tried adding `postgresql.lib`, `pkg-config`, and `libpqxx` (only because I didn't find a `libpq` package) to the buildInputs (individually and in combination), but none made any difference.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-33-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(ivan): `"nixos-18.09pre143771.a8c71037e04, nixpkgs-18.09pre145919.adbd3ead271"`
 - nixpkgs: `/home/ivan/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46208
