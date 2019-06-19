From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Wed, 19 Jun 2019 12:23:17 +0000
Message-ID: <63108.c503537967@nixpkgs.nixlore.dev>
In-Reply-To: <63108@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#issuecomment-503537967
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a nix-review on my small laptop
 ```
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/teto/.cache/nix-review/pr-63108/build.nix
warning: unable to download 'https://cache.nixos.org/nar/1m6mi9lqicbr35dz9f446xzl371x0qndv1fngky6br4va7gd9gkb.nar.xz': HTTP error 200 (curl error: Timeout was reached); retrying in 340 ms
error 9 while decompressing xz file
note: keeping build directory '/tmp/nix-build-cwrap-5.1.drv-0'
builder for '/nix/store/fxqdakkz56rq89mq7lvfzpllanxidczc-cwrap-5.1.drv' failed with exit code 1; last 7 log lines:
  unpacking sources
  unpacking source archive /nix/store/mk5wiijwd5pk7s635xiff4amrcv58vyj-torch-distro-f972c42/pkg/cwrap
  source root is cwrap
  patching sources
  building
  
  Error: Failed finding Lua library. You may need to configure LUA_LIBDIR.
note: keeping build directory '/tmp/nix-build-paths-5.1.drv-0'
builder for '/nix/store/qyfifpyyv0pzfzwcn6ng418sifzkczx3-paths-5.1.drv' failed with exit code 1; last 7 log lines:
  unpacking sources
  unpacking source archive /nix/store/mk5wiijwd5pk7s635xiff4amrcv58vyj-torch-distro-f972c42/pkg/paths
  source root is paths
  patching sources
  building
  
  Error: Failed finding Lua library. You may need to configure LUA_LIBDIR.
cannot build derivation '/nix/store/kbk6lnzxwpl2rvcahsdcm09f4l3gxlnx-torch-5.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rk8l0lw47zccsm1nmmnx77hl5dkgn9ik-gnuplot-5.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/m5f2bdza1875z97qqqqd2bk58ff07618-graph-5.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4a17a4xjrxh23c5l0bkwb3nzqa8wsag8-optim-5.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mfx6kf1f96bc3hdphcz06i69aly6ll1s-sys-5.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/c4gfkxvbzsfmrvkmfx2afkm5jm13j42j-xlua-5.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mh45f8smp8z2m960aia60sgp1bv9r694-env.drv': 8 dependencies couldn't be built
[304 built (2 failed), 447 copied (2489.2 MiB), 668.5 MiB DL]
error: build of '/nix/store/mh45f8smp8z2m960aia60sgp1bv9r694-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/63108
36 package are marked as broken and were skipped:
lua51Packages.digestif lua52Packages.bit32 lua52Packages.digestif lua52Packages.http lua52Packages.ltermbox lua52Packages.luaposix lua53Packages.bit32 lua53Packages.http lua53Packages.ltermbox lua53Packages.luabitop lua53Packages.luaposix luaPackages.bit32 luaPackages.digestif luaPackages.http luaPackages.ltermbox luaPackages.luaposix luajitPackages.bit32 luajitPackages.digestif luajitPackages.http luajitPackages.ltermbox luajitPackages.luaffi luajitPackages.luaposix mudlet torch-repl torchPackages.dok torchPackages.image torchPackages.itorch torchPackages.lbase64 torchPackages.luaffifb torchPackages.luafilesystem torchPackages.nn torchPackages.nngraph torchPackages.penlight torchPackages.sundown torchPackages.trepl torchPackages.unsup

8 package failed to build:
torchPackages.cwrap torchPackages.gnuplot torchPackages.graph torchPackages.optim torchPackages.paths torchPackages.sys torchPackages.torch torchPackages.xlua

266 package were build:
awesome curseradio deepin.dde-file-manager deepin.deepin-movie-reborn gnome-mpv lua51Packages.ansicolors lua51Packages.argparse lua51Packages.basexx lua51Packages.binaryheap lua51Packages.bit32 lua51Packages.busted lua51Packages.cjson lua51Packages.compat53 lua51Packages.coxpcall lua51Packages.cqueues lua51Packages.cyrussasl lua51Packages.dkjson lua51Packages.fifo lua51Packages.http lua51Packages.inspect lua51Packages.ldoc lua51Packages.lgi lua51Packages.lpeg lua51Packages.lpeg_patterns lua51Packages.lpeglabel lua51Packages.lpty lua51Packages.lrexlib-gnu lua51Packages.lrexlib-pcre lua51Packages.lrexlib-posix lua51Packages.ltermbox lua51Packages.lua-cmsgpack lua51Packages.lua-iconv lua51Packages.lua-lsp lua51Packages.lua-messagepack lua51Packages.lua-term lua51Packages.lua-toml lua51Packages.lua-zlib lua51Packages.lua_cliargs lua51Packages.luabitop lua51Packages.luacheck lua51Packages.luadbi lua51Packages.luadbi-mysql lua51Packages.luadbi-postgresql lua51Packages.luadbi-sqlite3 lua51Packages.luaevent lua51Packages.luaexpat lua51Packages.luaffi lua51Packages.luafilesystem lua51Packages.luaossl lua51Packages.luaposix lua51Packages.luarocks lua51Packages.luarocks-nix lua51Packages.luasec lua51Packages.luasocket lua51Packages.luasql-sqlite3 lua51Packages.luassert lua51Packages.luasystem lua51Packages.luazip lua51Packages.luuid lua51Packages.luv lua51Packages.markdown lua51Packages.mediator_lua lua51Packages.mpack lua51Packages.nvim-client lua51Packages.penlight lua51Packages.rapidjson lua51Packages.say lua51Packages.std__debug lua51Packages.std_normalize lua51Packages.stdlib luaPackages.ansicolors luaPackages.argparse luaPackages.basexx luaPackages.binaryheap luaPackages.busted luaPackages.cjson luaPackages.compat53 luaPackages.coxpcall luaPackages
```
torchPackages seemed to be broken beforehand, as for lua52Packages.ltermbox or digesti marked as broken, it's more like they should not be available for this interpreter. We might need to change that to make the messages clearer. Anyway it was there before the PR. Important packages seem to build fine even though it might be worth to test them.
