From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua: convert some more packages
Date: Thu, 14 Feb 2019 10:46:29 +0000
Message-ID: <55747.c463581429@nixpkgs.nixlore.dev>
In-Reply-To: <55747@nixpkgs.nixlore.dev>
References: <55747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55747#issuecomment-463581429
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review shows some errors which is strange since building just lua-zlib works fine.

Maybe zlib is not properly propagated and I should set ZLIB_DIR
```
  Error: Could not find header file for ZLIB
    No file zlib.h in /nix/store/vj3hlhyh30bmc2n84v3zn9hj320ahvf4-lua-5.2.4/include
  You may have to install ZLIB in your system and/or pass ZLIB_DIR or ZLIB_INCDIR to the luarocks command.
  Example: luarocks install lua-zlib ZLIB_DIR=/usr/local
note: keeping build directory '/tmp/nix-build-lua5.3-lua-zlib-1.2-0.drv-1'
builder for '/nix/store/f0n39nj50wc801ry9jcpcr0n1aldzgqd-lua5.3-lua-zlib-1.2-0.drv' failed with exit code 1; last 10 log lines:
  configuring
  building
  patching script interpreter paths in .
  installing
  Warning: The directory '' or its parent directory is not owned by the current user and the cache has been disabled. Please check the permissions and owner of that directory. If executing /nix/store/kqnggi6xw7wma3pc9hybkpgrbq27hsma-luarocks-2.4.4/bin/.luarocks-wrapped with sudo, you may want sudo's -H flag.
  
  Error: Could not find header file for ZLIB
    No file zlib.h in /nix/store/vj3hlhyh30bmc2n84v3zn9hj320ahvf4-lua-5.2.4/include
  You may have to install ZLIB in your system and/or pass ZLIB_DIR or ZLIB_INCDIR to the luarocks command.
  Example: luarocks install lua-zlib ZLIB_DIR=/usr/local
cannot build derivation '/nix/store/rw447zf7f3fshcgd5lsis906ymkf40yg-sile-0.9.5.1.drv': 1 dependencies couldn't be built
note: keeping build directory '/tmp/nix-build-luakit-2017.08.10.drv-0'
builder for '/nix/store/fc56mv5c9sdg0lb49ccccz9jy0y0c5rf-luakit-2017.08.10.drv' failed with exit code 2; last 10 log lines:
  	no file '/usr/local/lib/lua/5.1/lfs.so'
  	no file '/nix/store/jqyzldswfipxhfa19hlxpp6yx48f4961-luajit-2.1.0-beta3/lib/lua/5.1/lfs.so'
  	no file '/usr/local/lib/lua/5.1/loadall.so'
  stack traceback:
  	[C]: in function 'require'
  	build-utils/docgen/gen.lua:1: in main chunk
  	[C]: in function 'require'
  	./build-utils/docgen/makedoc.lua:9: in main chunk
  	[C]: at 0x00405500
  make: *** [Makefile:81: doc/apidocs/index.html] Error 1
cannot build derivation '/nix/store/s5lmrily8m70526092gdfrpac4z3i66g-env.drv': 6 dependencies couldn't be built
[27 built (5 failed), 262 copied (706.6 MiB), 162.8 MiB DL]
error: build of '/nix/store/s5lmrily8m70526092gdfrpac4z3i66g-env.drv' failed
6 package failed to build:
lua51Packages.luazlib lua52Packages.luazlib lua53Packages.luazlib luajitPackages.luazlib luakit sile

24 package were build:
lua51Packages.busted lua51Packages.lua-zlib lua51Packages.luacheck lua51Packages.luaexpat lua51Packages.luafilesystem lua51Packages.penlight lua52Packages.busted lua52Packages.lua-zlib lua52Packages.luacheck lua5_expat lua52Packages.luafilesystem lua52Packages.penlight lua53Packages.busted lua53Packages.lua-zlib lua53Packages.luacheck lua53Packages.luafilesystem lua53Packages.penlight luajitPackages.busted luajitPackages.lua-zlib luajitPackages.luacheck luajitPackages.luafilesystem luajitPackages.penlight prosody wordgrinder

```
but if I run `NIX_PATH="nixpkgs=/home/teto/nixpkgs2:$NIX_PATH" nix-shell -p 'lua5_3.withPackages(p: [ p.lua-zlib] )'` it is built ok.

sile could also be updated to use lua env as I did in https://github.com/teto/nixpkgs/tree/lua_envs
