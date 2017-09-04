From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run tests for neovim
Date: Mon, 04 Sep 2017 08:08:59 +0000
Message-ID: <11009.c326894746@nixpkgs.nixlore.dev>
In-Reply-To: <11009@nixpkgs.nixlore.dev>
References: <11009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11009#issuecomment-326894746
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly commenting for myself but after dropping in a shell `nix-shell -A neovim $HOME/nixpkgs2`, I do
```
cmakeConfigurePhase
export LUA_PATH="$LUA_PATH;$HOME/neovim/.deps/usr/share/lua/5.1/?.lua"
export LUA_CPATH="$HOME/neovim/.deps/usr/lib/lua/5.1/?/core.so;$HOME/neovim/.deps/usr/lib/lua/5.1/?.so;$LUA_CPATH"
 TEST_FILE=./test/functional/api/highlight_spec.lua make functionaltest VERBOSE=1
```
which still fails here because neovim default's.nix sets       `"-DLUA_PRG=${luaPackages.lua}/bin/lua"` to lua 5.2 but neovim itself always downloads luajit packages, see BuildLuarocks.cmake:
```
 BuildLuarocks(
    CONFIGURE_COMMAND ${DEPS_BUILD_DIR}/src/luarocks/configure
      --prefix=${HOSTDEPS_INSTALL_DIR} --force-config ${LUAROCKS_OPTS}
      --lua-suffix=jit
    INSTALL_COMMAND ${MAKE_PRG} bootstrap)
```
so there is a mismatch when loading libraries (for instance lfs.so = luafilesystem.so) because each interpreter needs its own library. In my case, neovim/.deps has luajit libraries while my interpreter is lua5.2. 
Overall the neovim package feels weird, like a mix of native nixos  and bundled packages. I don't mind  packaging the missing dependancies if it makes sense; some are already available on luarocks, I don't know if doing anything in nixos is needed (if nixos plans to automatically generate the packages from luarocks etc). For those interested in neovim-dev, it might be necessary to maintain a separate neovim-dev.nix I guess ?
