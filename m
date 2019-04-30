From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaJIT: cannot override version & packages
Date: Tue, 30 Apr 2019 21:36:21 +0000
Message-ID: <60469.c488124131@nixpkgs.nixlore.dev>
In-Reply-To: <60469@nixpkgs.nixlore.dev>
References: <60469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60469#issuecomment-488124131
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it shouldn't pull both versions, here is the better test case:
default.nix:
```
with import (fetchTarball https://github.com/NixOS/nixpkgs/archive/master.tar.gz) {};

let myluajit = (luajit.overrideAttrs (old: rec {
    name = "luajit-${version}";
    version = "2.1.0-beta3-${rev}";
    rev = "4589430";

    preBuild = ''
      buildFlagsArray+=(CFLAGS+=" -fPIC -O2 -msse4.2" XCFLAGS+=" -DLUAJIT_ENABLE_GC64" LDFLAGS+="-pthread")
    '';
    
    src = fetchFromGitHub {
      inherit rev;
      owner = "openresty";
      repo = "luajit2";
      sha256 = "15fkmkn3fv26vzic594xq2pcdx0wkyr8qksa3rj3nxkdwrndcx0k";
    };
    
    postInstall = ''
      ( cd "$out/include"; ln -s luajit-*/* . )
      ln -s "$out"/bin/luajit-* "$out"/bin/lua
      ln -s "$out/share/luajit-2.1.0-beta3/jit" "$out/share/lua/5.1/jit"
    '';
  })).override {                        
    packageOverrides = self: super: rec {
      rapidjson = super.callPackage ./pkgs/development/lua-modules/rapidjson { };
    };
  };
in stdenv.mkDerivation {
 name = "luaapp";
 buildInputs = [ myluajit myluajit.pkgs.luaposix ];
}
```

```bash
$ nix-shell default.nix
[nix-shell:~]$ luajit -e 'print("LUA MODULES:\n",(package.path:gsub("%;","\n\t")),"\n\nC MODULES:\n",(package.cpath:gsub("%;","\n\t")))'
LUA MODULES:
        /nix/store/376df992f3wix6calys1zqijh7y9syxk-luajit-2.1.0-beta3-4589430/share/lua/5.1/?.lua
        /nix/store/376df992f3wix6calys1zqijh7y9syxk-luajit-2.1.0-beta3-4589430/share/lua/5.1/?/init.lua
        /nix/store/5saniaxzy1gcplrsln0sgdc5n7sq0nc5-lua5.1-posix-34.0.4/share/lua/5.1/?.lua
        /nix/store/5saniaxzy1gcplrsln0sgdc5n7sq0nc5-lua5.1-posix-34.0.4/share/lua/5.1/?/init.lua
        /nix/store/qfwfj6zkmdr15y5rl9k5ixdw67ywcl7n-lua5.1-std.normalize-2.0.2-1/share/lua/5.1/?.lua
        /nix/store/qfwfj6zkmdr15y5rl9k5ixdw67ywcl7n-lua5.1-std.normalize-2.0.2-1/share/lua/5.1/?/init.lua
        /nix/store/s186vyibgdzpd3p09vmgxnm2m9aazb9v-luajit-2.1.0-beta3/share/lua/5.1/?.lua
        /nix/store/s186vyibgdzpd3p09vmgxnm2m9aazb9v-luajit-2.1.0-beta3/share/lua/5.1/?/init.lua
        /nix/store/14bxy3iw4z2fazw14djgay91yfxw8ya6-lua5.1-std._debug-1.0.1-1/share/lua/5.1/?.lua
        /nix/store/14bxy3iw4z2fazw14djgay91yfxw8ya6-lua5.1-std._debug-1.0.1-1/share/lua/5.1/?/init.lua  

C MODULES:
        /nix/store/376df992f3wix6calys1zqijh7y9syxk-luajit-2.1.0-beta3-4589430/lib/lua/5.1/?.so
        /nix/store/5saniaxzy1gcplrsln0sgdc5n7sq0nc5-lua5.1-posix-34.0.4/lib/lua/5.1/?.so
        /nix/store/s186vyibgdzpd3p09vmgxnm2m9aazb9v-luajit-2.1.0-beta3/lib/lua/5.1/?.so
        /nix/store/12k0zm5ggwc3rw06k7fwy0zj12cj68rw-lua5.1-bit32-5.3.0/lib/lua/5.1/?.so
```
Here we can see that myluajit.pkgs.luaposix is pulling original (not overridden) luajit.

If we take random recent commit before #59919

default.nix:
```
with import (fetchTarball https://github.com/NixOS/nixpkgs/archive/5d27751.tar.gz) {};
...
```
```
$ nix-shell default.nix
[nix-shell:~]$ luajit -e 'print("LUA MODULES:\n",(package.path:gsub("%;","\n\t")),"\n\nC MODULES:\n",(package.cpath:gsub("%;","\n\t")))'
LUA MODULES:
        /nix/store/sfq7n5kfqn05j68zgbs0ricv6gfg983y-luajit-2.1.0-beta3-4589430/share/lua/5.1/?.lua
        /nix/store/sfq7n5kfqn05j68zgbs0ricv6gfg983y-luajit-2.1.0-beta3-4589430/share/lua/5.1/?/init.lua
        /nix/store/nnswprczbn8hq5nc1vlsb3f8ik95w5hv-lua5.1-posix-34.0.4/share/lua/5.1/?.lua
        /nix/store/nnswprczbn8hq5nc1vlsb3f8ik95w5hv-lua5.1-posix-34.0.4/share/lua/5.1/?/init.lua
        /nix/store/qamig0q4ynrg49a0gwzrshpawfhrb7bv-lua5.1-std.normalize-2.0.1/share/lua/5.1/?.lua
        /nix/store/qamig0q4ynrg49a0gwzrshpawfhrb7bv-lua5.1-std.normalize-2.0.1/share/lua/5.1/?/init.lua
        /nix/store/wx3zl6hz9p9n4ilajcjfs50fahfqwhi0-lua5.1-std._debug-1.0/share/lua/5.1/?.lua
        /nix/store/wx3zl6hz9p9n4ilajcjfs50fahfqwhi0-lua5.1-std._debug-1.0/share/lua/5.1/?/init.lua      

C MODULES:
        /nix/store/sfq7n5kfqn05j68zgbs0ricv6gfg983y-luajit-2.1.0-beta3-4589430/lib/lua/5.1/?.so
        /nix/store/nnswprczbn8hq5nc1vlsb3f8ik95w5hv-lua5.1-posix-34.0.4/lib/lua/5.1/?.so
        /nix/store/x817q3rnifg56lnq9pfgnacd5z2qlq2s-lua5.1-bit32-5.3.0/lib/lua/5.1/?.so
```
It works as expected.
