From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Neovim: 0.3.8 -> 0.4.2
Date: Tue, 17 Sep 2019 11:14:42 +0000
Message-ID: <68882.c532175887@nixpkgs.nixlore.dev>
In-Reply-To: <68882@nixpkgs.nixlore.dev>
References: <68882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68882#issuecomment-532175887
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs that's odd, it works for me :thinking:
```
$ nix-build /nix/store/n75qgv69p7vwbs3nq0250xw0i60m8hq4-luajit-2.1.0-beta3-luv-1.30.0-0.drv --check
checking outputs of '/nix/store/n75qgv69p7vwbs3nq0250xw0i60m8hq4-luajit-2.1.0-beta3-luv-1.30.0-0.drv'...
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
cp: cannot stat '/nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/luv-1.30.0-0-rocks/luv/1.30.0-0/lib/libluv.so.1': No such file or directory
No existing manifest. Attempting to rebuild...
luv 1.30.0-0 is now installed in /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0 (license: Apache 2.0)

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0
shrinking /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/lib/lua/5.1/libluv.so.1.30.0
strip is /nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0/lib
patching script interpreter paths in /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0
checking for references to /build/ in /nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0...
/nix/store/mp4qm3fmckcignpwb58apzcy2yqr7681-luajit-2.1.0-beta3-luv-1.30.0-0
```
I was going to ask if you had some kind of overlay, but It's the same hash(!), so there's some kind of reproducibility issue I guess.

Your version works because you're using `luv.so` instead of `libluv.so`:
```diff
((824869c3fc0...))$ git diff neovim/0.4.2 -- pkgs/applications/editors/neovim/default.nix
diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index d573a83a73d..6808d7115c5 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -79,7 +79,7 @@ in
 
     cmakeFlags = [
       "-DGPERF_PRG=${gperf}/bin/gperf"
-      "-DLIBLUV_LIBRARY=${lua.pkgs.luv.libluv}/lib/lua/${lua.luaversion}/libluv.so"
+      "-DLIBLUV_LIBRARY=${lua.pkgs.luv}/lib/lua/${lua.luaversion}/luv.so"
       "-DLUA_PRG=${neovimLuaEnv.interpreter}"
     ]
     ++ optional doCheck "-DBUSTED_PRG=${neovimLuaEnv}/bin/busted"
```
If I change that line back, I get this:
```
((824869c3fc0...) *)$ nix-build . -A neovim
...
make[2]: *** No rule to make target '/nix/store/q8jd6bykxb6j9x0cvcq5qq6gddr99if2-luajit-2.1.0-beta3-luv-1.30.0-0/lib/lua/5.1/libluv.so', needed by 'bin/nvim'.  Stop.
make[2]: *** Waiting for unfinished jobs....
[100%] Building C object src/nvim/CMakeFiles/nvim.dir/xdiff/xutils.c.o
make[1]: *** [CMakeFiles/Makefile2:3314: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/f88f3ssv6sspkzcdh0dbq1x53lddiprn-neovim-unwrapped-0.4.2.drv' failed with exit code 2
cannot build derivation '/nix/store/v177v5x4b0dv1rf6p6lrlna4sh4zrmj8-neovim-0.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/v177v5x4b0dv1rf6p6lrlna4sh4zrmj8-neovim-0.4.2.drv' failed
```
```
((824869c3fc0...) *)$ stat /nix/store/q8jd6bykxb6j9x0cvcq5qq6gddr99if2-luajit-2.1.0-beta3-luv-1.30.0-0/lib/lua/5.1/libluv.so
stat: cannot stat '/nix/store/q8jd6bykxb6j9x0cvcq5qq6gddr99if2-luajit-2.1.0-beta3-luv-1.30.0-0/lib/lua/5.1/libluv.so': No such file or directory
```
Which is why I put the `ln` there in the first place.

I guess since Neovim works with `luv.so` now, we can just use that. But it would be nice to figure out what the problem here is. Does it reproduce for other people?
