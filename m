From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haproxy: Cleaning up and enable LUA and PCRE
Date: Wed, 15 Mar 2017 13:11:19 +0000
Message-ID: <23901.c286736434@nixpkgs.nixlore.dev>
In-Reply-To: <23901@nixpkgs.nixlore.dev>
References: <23901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23901#issuecomment-286736434
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on OS X with:
```
make flags: SHELL=/nix/store/0z0ll7i4xxjhdl8gzpizppcyhyhpmak5-bash-4.4-p5/bin/bash PREFIX=${out} TARGET=generic  USE_LUA=yes LUA_LIB=/nix/store/d0qygi7yd6n2imf765h66ks9vd5z05sl-lua-5.3.0/lib LUA_INC=/nix/store/d0qygi7yd6n2imf765h66ks9vd5z05sl-lua-5.3.0/include USE_PCRE=yes USE_PCRE_JIT=yes USE_OPENSSL=yes USE_ZLIB=yes CC=cc USE_KQUEUE=1 
Makefile:610: *** unable to automatically detect the Lua library name, you can enforce its name with LUA_LIB_NAME=<name> (where <name> can be lua5.3, lua53, lua, ...).  Stop.
```
I have no clue why this is not working. The files in `/nix/store/d0qygi7yd6n2imf765h66ks9vd5z05sl-lua-5.3.0/lib` are `liblua.5.3.0.dylib`, `liblua.5.3.dylib` and `liblua.dylib`. The relevant section in the `Makefile` looks like this:
``` make
ifneq ($(USE_LUA),)
check_lua_lib = $(shell echo "int main(){}" | $(CC) -o /dev/null -x c - $(2) -l$(1) 2>/dev/null && echo $(1))

BUILD_OPTIONS   += $(call ignore_implicit,USE_LUA)
OPTIONS_CFLAGS  += -DUSE_LUA $(if $(LUA_INC),-I$(LUA_INC))
LUA_LD_FLAGS := -Wl,--export-dynamic $(if $(LUA_LIB),-L$(LUA_LIB))
ifeq ($(LUA_LIB_NAME),)
# Try to automatically detect the Lua library
LUA_LIB_NAME := $(firstword $(foreach lib,lua5.3 lua53 lua,$(call check_lua_lib,$(lib),$(LUA_LD_FLAGS))))
ifeq ($(LUA_LIB_NAME),)
$(error unable to automatically detect the Lua library name, you can enforce its name with LUA_LIB_NAME=<name> (where <name> can be lua5.3, lua53, lua, ...))
endif
endif
```
Darwin-support was added by @pmahoney. Can you look into this?
