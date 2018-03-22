From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot installation fails
Date: Thu, 22 Mar 2018 13:17:16 +0000
Message-ID: <37623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37623
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't install godot.

### Steps to reproduce

`nix-env -i godot`:

```
installing 'godot-2.1.4'
these derivations will be built:
  /nix/store/j514j16fciihqg445y90hmy2fk4fs1sk-godot-2.1.4.drv
building '/nix/store/j514j16fciihqg445y90hmy2fk4fs1sk-godot-2.1.4.drv'...
unpacking sources
unpacking source archive /nix/store/6rn606wkcqmgs5qg1gclaqrh43hspzja-source
source root is source
patching sources
applying patch /nix/store/nc25ig7r9i0klxhxbjqmr8xsc0ib0qp5-pkg_config_additions.patch
patching file platform/x11/detect.py
Hunk #1 succeeded at 143 (offset 4 lines).
configuring
no configure script, doing nothing
building
scons: Reading SConscript files ...
Your configured compiler appears to be GCC 7, which triggers issues in release builds for this version of Godot (fixed in Godot 3.0+).
You can use the Clang compiler instead with the `use_llvm=yes` option, or configure another compiler such as GCC 5 using the CC, CXX and LD flags.
Aborting..
builder for '/nix/store/j514j16fciihqg445y90hmy2fk4fs1sk-godot-2.1.4.drv' failed with exit code 255
error: build of '/nix/store/j514j16fciihqg445y90hmy2fk4fs1sk-godot-2.1.4.drv' failed
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.10-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(trialism): `"nixpkgs-18.09pre132003.13e74a838db"`
 - nixpkgs: `/home/trialism/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37623
