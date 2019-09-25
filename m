From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing LibLUV dependency for most recent neovim versions
Date: Wed, 25 Sep 2019 20:03:03 +0000
Message-ID: <64400.c535188832@nixpkgs.nixlore.dev>
In-Reply-To: <64400@nixpkgs.nixlore.dev>
References: <64400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64400#issuecomment-535188832
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys, I'm trying to build a [specific branch of Neovim](https://github.com/erw7/neovim/tree/vim-8.1.0027) in a git checkout in order to check a certain [Neovim PR](https://github.com/neovim/neovim/pull/10433). I used `neovim-unwrapped`'s `default.nix` as a reference for my `shell.nix` (I use direnv) and I get the following error:
```
/var/src/neovim/src/nvim/lua/executor.c:35:10: fatal error: luv/luv.h: No such file or directory
 #include "luv/luv.h"
          ^~~~~~~~~~~
compilation terminated.
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:567: src/nvim/auto/lua/executor.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:3433: src/nvim/CMakeFiles/nvim.dir/all] Error 2
```
This error appears although Cmake runs fine. I use `cmakeFlags` just as we use in [`neovim-unwrapped`'s `default.nix`](https://github.com/NixOS/nixpkgs/blob/26f9a8a5738720d95e278030e9b6f34c9b7f3fc8/pkgs/applications/editors/neovim/default.nix#L79).

I tried to test that branch's build by directly editing `neovim-unwrapped`'s `default.nix` in my checkout of nixpkgs and the error didn't appear. If you are curios, the build wasn't totally successful but I've had [other errors](https://github.com/neovim/neovim/issues/11099) with it which seem to "advance" this one. This is my `shell.nix`:
```nix
with import <nixpkgs> {};
pkgs.mkShell rec {
  neovimLuaEnv = lua.withPackages(ps:
    (with ps; [
      lpeg
      luabitop
      mpack
      nvim-client
      luv
      coxpcall
      busted
      luafilesystem
      penlight
      inspect
      luaffi
    ])
  );
  cmakeFlags = [
    "-DGPERF_PRG=${gperf}/bin/gperf"
    "-DLUA_PRG=${neovimLuaEnv.interpreter}"
    "-DPREFER_LUA=ON"
    "-DBUSTED_PRG=${neovimLuaEnv}/bin/busted"
    
    "-DLIBLUV_LIBRARY=${lua.pkgs.luv}/lib/lua/${lua.luaversion}/luv.so"

    # This isn't part of neovim-unwrapped's default.nix but it's my attempt to
    # fix the missing header file as that's where I've found that luv.h
    "-DLIBLUV_INCLUDE_DIR=${neovimLuaEnv}/include"
  ];
  buildInputs = [
    gettext
    gperf
    libtermkey
    libuv
    libvterm
    luaPackages.luv
    msgpack
    ncurses
    neovimLuaEnv
    unibilium
    jemalloc
    libiconv
    procps
    glibcLocales
    cmake
    pkgconfig
  ];
}
```
BTW, I expected this issue to be closed now, since the [0.4.2 upgrade was merged](https://github.com/NixOS/nixpkgs/pull/68882). Are there any other luv related issues besides mine people are having?
