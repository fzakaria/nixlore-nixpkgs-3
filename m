From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: naming and configuration of packages
Date: Mon, 13 Nov 2017 10:26:44 +0000
Message-ID: <31599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31599
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Wine's naming and configuration is not optimal

### Machine architecture

The flag is called `build` and its possible values are `wine32`, `wine64` and `wineWow`, where `Wow` is the one that you actually want, when attempting to run 64bit code (see https://github.com/NixOS/nixpkgs/issues/21913)

### Versions

The flag is called `release` and has `stable`, `unstable` and `staging`. Most people that are adventurous enough to use `unstable` will probably want to use `staging`, which is maintained as a patch set on top of `unstable`.

### Configuration System

Wine is configured using `nixpkgs.config.wine`. Various NixOS Members have discouraged the use of `nixpkgs.config`. It seems, however, that this is because it lacks facilities for option schemas (a'la nixos module options), not because we already have a better alternative.

## Proposals

The proposal is to leave the current interface in as deprecated aliases. "Rename" should be understood as such.

- Rename the flag `build` to `architecture` (or `arch`?)
  - Rename `wine32` => `32bit`
  - Rename `wine64` => `64bit-only` **or** remove it altogether
  - Rename `wineWow` => `64bit`
- Rename the flag `release` to `version`, leave values as they are (adventurous users will care about `unstable` vs `staging`)
- Leave configuration via `nixpkgs.config` as is **or** implement new config purely as derivation attributes and deprecate `nixpkgs.config.wine`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31599
