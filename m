From: "treffynnon" <treffynnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [luaPackages.luasystem] Darwin install fails due to unecessary tight coupling with glibc
Date: Tue, 12 Nov 2019 05:10:52 +0000
Message-ID: <73270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73270
X-GitHub-Login: treffynnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing the Lua module/package of `busted` fails on OSX with a notice stating it cannot be installed on darwin architecture.

This is due to a tight coupling in the nix derivation for `luasystem` to `glibc` - this is performed in this override specification [lua-modules/overrides.nix#L228](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/overrides.nix#L228). Unfortunately, `glibc` is not available on darwin so this breaks the build for OSX.

**To Reproduce**
Steps to reproduce the behavior:
1. Specify `(pkgs.lua.withPackages(ps: with ps; [ luasystem ]))`
2. Attempt to build/nix-shell/rebuild on Darwin

**Expected behavior**
busted is built and installed.

**Additional context**
To workaround this I have the following `shell.nix` to get `busted` to install:
```nix
let
  pkgs = import (
    builtins.fetchTarball {
      name = "nix-master-25fb1e59d6";
      url = https://github.com/NixOS/nixpkgs/archive/25fb1e59d61b735f2e7c759c37feb449ce7eb8ae.tar.gz;
      sha256 = "0bxb2qlp9cf1g78pa2mqllp7d0s0n8ypr7m39q3rl76adlmkr8qa";
    }
  ) {};
  # remove the glibc override configured in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/overrides.nix#L228
  luaSystemNoGlibc = pkgs.luaPackages.luasystem.override({
    buildInputs = [];
  });
  # tie the custom luasystem into the busted dependencies specification
  bustedNoGlibc = with pkgs; luaPackages.busted.override({
    propagatedBuildInputs = with luaPackages; [ lua lua_cliargs luafilesystem luaSystemNoGlibc dkjson say luassert lua-term penlight mediator_lua ];
  });
  # ignore collisions between versions of lua - they look to be the same - not sure why it happens
  luaBusted = (pkgs.lua.withPackages(ps: with ps; [ bustedNoGlibc ])).override(args: {
    ignoreCollisions = true;
  });
in
  with pkgs;
  stdenv.mkDerivation {
    name = "nix-setup";
    buildInputs = [
      bashInteractive
      # install the custom busted library
      luaBusted
    ];
  }
```

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(simon): `"darwin, home-manager-19.09, nixpkgs-20.03pre197736.91d5b3f07d2"`
 - nixpkgs: `/Users/simon/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  luaPackages.luasystem
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73270
