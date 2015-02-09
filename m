From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luabitop won't build on osx
Date: Mon, 09 Feb 2015 13:52:09 +0000
Message-ID: <6260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6260
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC is set to gcc which is not available. Changing it leads to linker errors

```
clang -shared -fPIC  -o bit.so bit.o
Undefined symbols for architecture x86_64:
  "_luaL_checknumber", referenced from:
      _luaopen_bit in bit.o
      _bit_tobit in bit.o
      _bit_bnot in bit.o
      _bit_band in bit.o
      _bit_bor in bit.o
      _bit_bxor in bit.o
      _bit_lshift in bit.o
      ...
  "_luaL_error", referenced from:
      _luaopen_bit in bit.o
  "_luaL_setfuncs", referenced from:
      _luaopen_bit in bit.o
  "_lua_createtable", referenced from:
      _luaopen_bit in bit.o
  "_lua_gettop", referenced from:
      _bit_band in bit.o
      _bit_bor in bit.o
      _bit_bxor in bit.o
  "_lua_pushlstring", referenced from:
      _bit_tohex in bit.o
  "_lua_pushnumber", referenced from:
      _luaopen_bit in bit.o
      _bit_tobit in bit.o
      _bit_bnot in bit.o
      _bit_band in bit.o
      _bit_bor in bit.o
      _bit_bxor in bit.o
      _bit_lshift in bit.o
      ...
  "_lua_type", referenced from:
      _bit_tohex in bit.o
ld: symbol(s) not found for architecture x86_64
clang-3.5: error: linker command failed with exit code 1 (use -v to see invocation)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6260
