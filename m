From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson does not detect boost correctly
Date: Thu, 07 Feb 2019 18:08:37 +0000
Message-ID: <55409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55409
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
meson does not detect boost correctly.
```
Dependency Boost (filesystem, regex, system) found: NO

meson.build:3:0: ERROR:  Dependency "boost" not found

```
### Steps to reproduce
```
# meson-boost.nix
{ nixpkgs ? import <nixpkgs> {} }:
with nixpkgs;
stdenv.mkDerivation {
  name = "meson-boost";
  buildInputs = [
    boost
    meson
  ];
}
```
```
# meson.build
project('meson-boost', 'c', 'cpp')

dep_boost = dependency(
  'boost',
  modules: ['filesystem', 'regex', 'system'],
  static: true,
)
```
Then run `nix-shell meson-boost.nix`, and in the shell, run `meson build`.

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(val): `"nixpkgs-19.03pre167858.f2a1a4e93be"`
 - nixpkgs: `/Users/val/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55409
