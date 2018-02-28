From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Wed, 28 Feb 2018 15:14:54 +0000
Message-ID: <33903.c369270781@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#issuecomment-369270781
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arg while running the tests, I discovered that torch had alread implemented a similar luarocks-based thing (so basically i could have saved lot more time instead of investigating the luarocks way :'( )

So now I have problems with torch I had  started converting the program to use buildLuaPackage instead of buildLuaRocks but my buildLuaPackage works only if src.rock are available and it seems a lot of torch packages are not available on luarocks either in rockspec or in src.rock format. So I resolved to not touch the package (or later) but I still have this problem with  `nix-shell -p torch ~/nixpkgs --show-trace`. @raskin as the maintainer of torch, any idea how to solve the problem ? It seems to fail also for me on nixos-unstable ?
(each interpreter has a list of potential candidates LuaPathSearchPaths to build LUA_PATH, and  lua-5/setup-hook.sh adds to LUA_PATH only the candidates match some file).
```

CMake Deprecation Warning at lib/luaT/CMakeLists.txt:3 (CMAKE_POLICY):
  The OLD behavior for policy CMP0026 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.

[removed, made the thread hard to read]
	no file '/nix/store/aw4mi08z2s3pmra6kis7an3nlkyx4jf2-readline-6.3p08/lib/lua/5.1/torchcwrap.so'
	no file '/nix/store/aw4mi08z2s3pmra6kis7an3nlkyx4jf2-readline-6.3p08/share/lua/5.1/torchcwrap.so'
	no file '/nix/store/k94nxs4skqs7q8qvwi0marx4m0b5gn2m-pkg-config-0.29.2/lib/lua/5.1/torchcwrap.so'
	no file '/nix/store/k94nxs4skqs7q8qvwi0marx4m0b5gn2m-pkg-config-0.29.2/share/lua/5.1/torchcwrap.so'
	no file '/nix/store/qhjgxr1z1i0sgfian1nl51nca9h26kw7-which-2.21/lib/lua/5.1/torchcwrap.so'
	no file '/nix/store/qhjgxr1z1i0sgfian1nl51nca9h26kw7-which-2.21/share/lua/5.1/torchcwrap.so'
stack traceback:
	[C]: in function 'require'
	...re20160820.drv-0/distro-8b6a834/pkg/torch/TensorMath.lua:3: in main chunk
	[C]: at 0x00405b30

make[2]: *** [CMakeFiles/torch.dir/build.make:62: TensorMath.c] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/torch.dir/build.make:66: random.c] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/torch.dir/all] Error 2
make: *** [Makefile:130: all] Error 2

Error: Build error: Failed building.
cmake -E make_directory build && cd build && cmake .. -DCMAKE_BUILD_TYPE=Release -DLUA=/nix/store/inpr3pm100rkmk58p0nn7l80f7n6wi6v-torch-0.0pre20160820/bin/luajit -DLUALIB= -DLUA_BINDIR="/nix/store/inpr3pm100rkmk58p0nn7l80f7n6wi6v-torch-0.0pre20160820/bin" -DLUA_INCDIR="/nix/store/inpr3pm100rkmk58p0nn7l80f7n6wi6v-torch-0.0pre20160820/include" -DLUA_LIBDIR="/nix/store/inpr3pm100rkmk58p0nn7l80f7n6wi6v-torch-0.0pre20160820/lib" -DLUADIR="/nix/store/inpr3pm100rkmk58p0nn7l80f7n6wi6v-torch-0.0pre20160820/lib/luarocks/rocks/torch/scm-1/lua" -DLIBDIR="/nix/store/inpr3pm100rkmk58p0nn7l80f7n6wi6v-torch-0.0pre20160820/lib/luarocks/rocks/torch/scm-1/lib" -DCMAKE_INSTALL_PREFIX="/nix/store/inpr3pm100rkmk58p0nn7l80f7n6wi6v-torch-0.0pre20160820/lib/luarocks/rocks/torch/scm-1" && make -j$(getconf _NPROCESSORS_ONLN)
```
