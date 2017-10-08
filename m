From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Sun, 08 Oct 2017 05:07:07 +0000
Message-ID: <29954.c334983596@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#issuecomment-334983596
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej So I made a start on testing these. First I tested which packages on master actually do build without this change. To do this I came up with the following simple shell script (I'm not sure if there's a better way?):

build-lua-packages
``` shell
#! /usr/bin/env bash

set -e
cd $(nix-instantiate --find-file nixpkgs)

nix-build -A luaPackages.luabitop
nix-build -A luaPackages.luacheck
# nix-build -A luaPackages.luaevent # disabled
nix-build -A luaPackages.luaexpat
nix-build -A luaPackages.luafilesystem
nix-build -A luaPackages.luaposix
nix-build -A luaPackages.lpty
nix-build -A luaPackages.lua-iconv
nix-build -A luaPackages.luasec
nix-build -A luaPackages.luasocket
nix-build -A luaPackages.luxio
# nix-build -A luaPackages.luazip # disabled
nix-build -A luaPackages.luazlib
nix-build -A luaPackages.luastdlib
nix-build -A luaPackages.lrexlib
nix-build -A luaPackages.luasqlite3
nix-build -A luaPackages.lpeg
nix-build -A luaPackages.cjson
nix-build -A luaPackages.mpack

nix-build -A luajitPackages.luabitop
nix-build -A luajitPackages.luacheck
nix-build -A luajitPackages.luaevent
# nix-build -A luajitPackages.luaexpat # master fails
nix-build -A luajitPackages.luafilesystem
nix-build -A luajitPackages.luaposix
nix-build -A luajitPackages.lpty
nix-build -A luajitPackages.lua-iconv
nix-build -A luajitPackages.luasec
nix-build -A luajitPackages.luasocket
nix-build -A luajitPackages.luxio
# nix-build -A luajitPackages.luazip # master fails
nix-build -A luajitPackages.luazlib
nix-build -A luajitPackages.luastdlib
nix-build -A luajitPackages.lrexlib
nix-build -A luajitPackages.luasqlite3
nix-build -A luajitPackages.lpeg
# nix-build -A luajitPackages.cjson # master fails
# nix-build -A luajitPackages.mpack # marked as broken

nix-build -A lua51Packages.luabitop
nix-build -A lua51Packages.luacheck
nix-build -A lua51Packages.luaevent
nix-build -A lua51Packages.luaexpat
nix-build -A lua51Packages.luafilesystem
nix-build -A lua51Packages.luaposix
nix-build -A lua51Packages.lpty
nix-build -A lua51Packages.lua-iconv
nix-build -A lua51Packages.luasec
nix-build -A lua51Packages.luasocket
nix-build -A lua51Packages.luxio
nix-build -A lua51Packages.luazip
nix-build -A lua51Packages.luazlib
nix-build -A lua51Packages.luastdlib
nix-build -A lua51Packages.lrexlib
nix-build -A lua51Packages.luasqlite3
nix-build -A lua51Packages.lpeg
nix-build -A lua51Packages.cjson
nix-build -A lua51Packages.mpack
```
The commented out lines represent those which do not build, either due to being disabled or marked as broken, or if they just fail to build. 3 luajit packages fail to build (which are not disabled or marked as broken), so they've been commented out.

So *with* this change, so far already `luaPackages.luacheck` fails to build with the following:
```
$ nix-build -A luaPackages.luacheck
these derivations will be built:
  /nix/store/knhxha3f43c3iny65da0a3z17lj1zy6h-lua5.2-luacheck0.20.0.drv
building path(s) ‘/nix/store/0vli0j701svgprgdy6gync8vx21qrf9c-lua5.2-luacheck0.20.0’
unpacking sources
unpacking source archive /nix/store/nxkk3wa4m8cqx6204jamcd1yh20agvwg-luacheck-0.20.0-src
source root is luacheck-0.20.0-src
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/flb9ar1xdd13c606aa4my9miy3iv4vyk-bash-4.4-p12/bin/bash PREFIX=\$\(out\) LUA_LIBDIR=\$\(out\)/lib/lua/5.2 LUA_INC=-I/nix/store/2gx8l35r9b7arlmp9a1b8psbjlkfry1i-lua-5.2.3/include
make: *** No targets specified and no makefile found.  Stop.
builder for ‘/nix/store/knhxha3f43c3iny65da0a3z17lj1zy6h-lua5.2-luacheck0.20.0.drv’ failed with exit code
2
error: build of ‘/nix/store/knhxha3f43c3iny65da0a3z17lj1zy6h-lua5.2-luacheck0.20.0.drv’ failed
```
I have a feeling it could be the `\$\(out\)` escaping going on with `PREFIX` and `LUA_LIBDIR`, but I'm not sure how that's happening or if that's expected or not.. :confused: Any ideas?
