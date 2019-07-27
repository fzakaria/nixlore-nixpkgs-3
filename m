From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgis: support macOS
Date: Sat, 27 Jul 2019 04:53:46 +0000
Message-ID: <65452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65452
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pkgs/servers/sql/postgresql/ext/postgis.nix has `platforms = platforms.linux`, preventing it from being used on other platforms, particularly Darwin in my case.

**To Reproduce**

1. Populate shell.nix:
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.stdenv.mkDerivation {
  name="good";
  buildInputs = [ (pkgs.postgresql.withPackages (p: [ p.postgis ])) ];
}
```
2. Run nix-shell to get this error:

error: Package ‘postgis-2.5.2’ in /Users/lukeworth/.nix-defexpr/channels/nixpkgs/pkgs/servers/sql/postgresql/ext/postgis.nix:63 is not supported on ‘x86_64-darwin’, refusing to evaluate.

**Expected behavior**
Produce a postgresql-and-plugins package with postgis available.

**Additional context**
Simply allowing `platforms = platforms.all` doesn't work immediately because PostGIS' build system is quirky. There was some relevant-looking discussion on #38369.

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(lukeworth): `"nixpkgs-19.09pre185562.00ef72610c8"`
 - nixpkgs: `/Users/lukeworth/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65452
