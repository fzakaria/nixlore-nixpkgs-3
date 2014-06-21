From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Loading lua modules
Date: Sat, 21 Jun 2014 16:37:20 +0000
Message-ID: <3036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3036
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lua is looking for modules within the wrong path: `/usr/lib/lua/` instead of `/lib/lua/`

```
# lua -l "foobar"

lua: module 'foobar' not found:
        no field package.preload['foobar']
        no file './foobar.lua'
        no file '/usr/share/lua/5.1/foobar.lua'
        no file '/usr/share/lua/5.1/foobar/init.lua'
        no file '/usr/lib/lua/5.1/foobar.lua'
        no file '/usr/lib/lua/5.1/foobar/init.lua'
        no file './foobar.so'
        no file '/usr/lib/lua/5.1/foobar.so'
        no file '/usr/lib/lua/5.1/loadall.so
```

Within the nix expression the correct path for `make` is set:

``` nix
INSTALL_TOP=$out
```

Also the prefixes in `$out/lib/pkgconfig/lua.pc` are correct.

What can I do? How can I change this behavior?
I tried to add a setup-hook with an `export LUA_PATH=` but that didn't work. Any suggestions?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3036
