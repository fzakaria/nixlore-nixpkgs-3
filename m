From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run tests for neovim
Date: Mon, 04 Sep 2017 06:23:57 +0000
Message-ID: <11009.c326875900@nixpkgs.nixlore.dev>
In-Reply-To: <11009@nixpkgs.nixlore.dev>
References: <11009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11009#issuecomment-326875900
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am looking into this. Appending path towards lua libraries in ".deps" in `LUA_PATH` improves the situation a bit (e.g., export LUA_PATH="$LUA_PATH;.deps/usr/share/lua/5.1"), yet I am stuck on:

```
-- Output to stderr:
/home/teto/neovim/.deps/usr/bin/luajit: /home/teto/neovim/.deps/usr/share/lua/5.1/pl/path.lua:30: pl.path requires LuaFileSystem
stack traceback:
	[C]: in function 'error'
	/home/teto/neovim/.deps/usr/share/lua/5.1/pl/path.lua:30: in main chunk
	[C]: in function 'require'
	/home/teto/neovim/.deps/usr/share/lua/5.1/busted/runner.lua:3: in main chunk
	[C]: in function 'require'
	...deps/usr/lib/luarocks/rocks/busted/2.0.rc12-1/bin/busted:3: in main chunk
	[C]: at 0x00404490
```
aka the tests fail to find luafilesystem. 
```
local res,lfs = _G.pcall(_G.require,'lfs')
if res then
    attributes = lfs.attributes
    currentdir = lfs.currentdir
    link_attrib = lfs.symlinkattributes
else
    error("pl.path requires LuaFileSystem")
end
```
One needs to modify LUA_CPATH for that one but I haven't succeded (yet) to load the correct lfs.so. Also I note that I have some strange paths in my generated LUA_CPATH as it mixes "5.1" with "5.2" as in "hhla5nzzkdv608j0a6djxkw8h1abma49-lua5.1-filesystem-1.6.2/share/lua/5.2/?.so;". Dunno if that's normal :s
