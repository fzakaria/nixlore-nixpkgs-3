From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Neovim: 0.3.8 -> 0.4.2
Date: Mon, 16 Sep 2019 14:14:16 +0000
Message-ID: <68882.c531796341@nixpkgs.nixlore.dev>
In-Reply-To: <68882@nixpkgs.nixlore.dev>
References: <68882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68882#issuecomment-531796341
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming I'm getting a failure on your branch when attempting `nix-build -A neovim`:
```
nix-build -A neovim
these derivations will be built:
  /nix/store/n75qgv69p7vwbs3nq0250xw0i60m8hq4-luajit-2.1.0-beta3-luv-1.30.0-0.drv
  /nix/store/rp6kb1aha635zvbbbvlc54rhnrmm7vb9-luajit-2.1.0-beta3-env.drv
  /nix/store/szihpmibzjwiqy7g5y84m65gl9ww6vq2-neovim-unwrapped-0.4.2.drv
  /nix/store/3ppk2xdwh034yahs04yb2r87w5p3r19x-neovim-0.4.2.drv
building '/nix/store/rp6kb1aha635zvbbbvlc54rhnrmm7vb9-luajit-2.1.0-beta3-env.drv'...
building '/nix/store/n75qgv69p7vwbs3nq0250xw0i60m8hq4-luajit-2.1.0-beta3-luv-1.30.0-0.drv'...
created 16 symlinks in user environment
unpacking sources
unpacking source archive /nix/store/iqsk16lkjsixwmrq9w3b6szh4nm3mpcf-luv-1.30.0-0.src.rock

Done. You may now enter directory
luv-1.30.0-0/luv-1.30.0-0
and type 'luarocks make' to build.
source root is ./luv-1.30.0-0/luv-1.30.0-0
setting SOURCE_DATE_EPOCH to timestamp 1561806879 of file ./luv-1.30.0-0/luv-1.30.0-0/src/work.c
patching sources
configuring
building
patching script interpreter paths in .
./deps/lua-compat-5.3/tests/test.lua: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/0sq4xf1gdkw7r29a804mf08yk0h0zd53-luajit-2.1.0-beta3/bin/lua"
installing
Warning: unmatched variable LUA_LIBDIR
-- The C compiler identification is GNU 8.3.0
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0/bin/gcc
-- Check for working C compiler: /nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0/bin/gcc
-- Check for working C compiler: /nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Found LIBUV: /nix/store/njwv39ld47874ssn3ww3pz5q621gcncs-libuv-1.30.1/lib/libuv.so
-- Lua: using information from luarocks
-- LUA_LIBDIR:
-- LUA_INCDIR: /nix/store/0sq4xf1gdkw7r29a804mf08yk0h0zd53-luajit-2.1.0-beta3/include/luajit-2.1
-- LUA: /nix/store/0sq4xf1gdkw7r29a804mf08yk0h0zd53-luajit-2.1.0-beta3/bin/luajit
-- Lua library: LUA_LIBRARIES-NOTFOUND
-- Configuring done
-- Generating done
-- Build files have been written to: /build/luv-1.30.0-0/luv-1.30.0-0/build.luarocks
Scanning dependencies of target luv
[ 50%] Building C object CMakeFiles/luv.dir/src/luv.c.o
[100%] Linking C shared library libluv.so
[100%] Built target luv
[100%] Built target luv
Install the project...
-- Install configuration: ""
-- Installing: /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/luv-1.30.0-0-rocks/luv/1.30.0-0/lib/libluv.so.1.30.0
-- Installing: /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/luv-1.30.0-0-rocks/luv/1.30.0-0/lib/libluv.so.1
-- Installing: /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/luv-1.30.0-0-rocks/luv/1.30.0-0/lib/libluv.so
-- Installing: /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/include/luv/luv.h
-- Installing: /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/include/luv/util.h
-- Installing: /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/include/luv/lhandle.h
-- Installing: /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/include/luv/lreq.h

cp: cannot stat '/nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/luv-1.30.0-0-rocks/luv/1.30.0-0/lib/libluv.so': No such file or directory
No existing manifest. Attempting to rebuild...
luv 1.30.0-0 is now installed in /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0 (license: Apache 2.0)

ln: failed to create symbolic link '/nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/lib/lua/5.1/libluv.so.1': File exists
builder for '/nix/store/n75qgv69p7vwbs3nq0250xw0i60m8hq4-luajit-2.1.0-beta3-luv-1.30.0-0.drv' failed with exit code 1
cannot build derivation '/nix/store/szihpmibzjwiqy7g5y84m65gl9ww6vq2-neovim-unwrapped-0.4.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3ppk2xdwh034yahs04yb2r87w5p3r19x-neovim-0.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3ppk2xdwh034yahs04yb2r87w5p3r19x-neovim-0.4.2.drv' failed
```
