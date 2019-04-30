From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LuaJIT: cannot override version & packages
Date: Tue, 30 Apr 2019 09:26:07 +0000
Message-ID: <60469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60469
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We are using overlay.nix:
```
self: super:
rec {
  luajit = (super.luajit.overrideAttrs (old: rec {
    name = "luajit-${version}";
    version = "2.1.0-beta3-${rev}";
    rev = "4589430";

    preBuild = ''
      buildFlagsArray+=(CFLAGS+=" -fPIC -O2 -msse4.2" XCFLAGS+=" -DLUAJIT_ENABLE_GC64" LDFLAGS+="-pthread")
    '';

    src = super.fetchFromGitHub {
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
      rapidjson     = super.callPackage ./pkgs/development/lua-modules/rapidjson { };
    };
  };

  luajitPackages = luajit.pkgs;
}
```

After #59919 was merged luajit.pkgs/luajitPackages are pulling original (not overridden version) of luajit. Maybe there is a better way to override luajit and add additional packages ? Suggestions are welcomed.

cc @teto 

### Steps to reproduce

E.g. use `luajit luajit.pkgs.luaposix` from overlay.

Before #59919:
```bash
$ luajit -e 'print("LUA MODULES:\n",(package.path:gsub("%;","\n\t")),"\n\nC MODULES:\n",(package.cpath:gsub("%;","\n\t")))'
LUA MODULES:
        /nix/store/sfq7n5kfqn05j68zgbs0ricv6gfg983y-luajit-2.1.0-beta3-4589430/share/lua/5.1/?.lua
        /nix/store/sfq7n5kfqn05j68zgbs0ricv6gfg983y-luajit-2.1.0-beta3-4589430/share/lua/5.1/?/init.lua
        /nix/store/nnswprczbn8hq5nc1vlsb3f8ik95w5hv-lua5.1-posix-34.0.4/share/lua/5.1/?.lua
        /nix/store/nnswprczbn8hq5nc1vlsb3f8ik95w5hv-lua5.1-posix-34.0.4/share/lua/5.1/?/init.lua
        /nix/store/qamig0q4ynrg49a0gwzrshpawfhrb7bv-lua5.1-std.normalize-2.0.1/share/lua/5.1/?.lua
        /nix/store/qamig0q4ynrg49a0gwzrshpawfhrb7bv-lua5.1-std.normalize-2.0.1/share/lua/5.1/?/init.lua
        /nix/store/wx3zl6hz9p9n4ilajcjfs50fahfqwhi0-lua5.1-std._debug-1.0/share/lua/5.1/?.lua
        /nix/store/wx3zl6hz9p9n4ilajcjfs50fahfqwhi0-lua5.1-std._debug-1.0/share/lua/5.1/?/init.lua
        /home/lblasc/ae/out/share/lua/5.1/?.lua 

C MODULES:
        /nix/store/sfq7n5kfqn05j68zgbs0ricv6gfg983y-luajit-2.1.0-beta3-4589430/lib/lua/5.1/?.so
        /nix/store/nnswprczbn8hq5nc1vlsb3f8ik95w5hv-lua5.1-posix-34.0.4/lib/lua/5.1/?.so
        /nix/store/x817q3rnifg56lnq9pfgnacd5z2qlq2s-lua5.1-bit32-5.3.0/lib/lua/5.1/?.so
```

After:
```bash
$ luajit -e 'print("LUA MODULES:\n",(package.path:gsub("%;","\n\t")),"\n\nC MODULES:\n",(package.cpath:gsub("%;","\n\t")))'
LUA MODULES:
        /nix/store/sfq7n5kfqn05j68zgbs0ricv6gfg983y-luajit-2.1.0-beta3-4589430/share/lua/5.1/?.lua
        /nix/store/sfq7n5kfqn05j68zgbs0ricv6gfg983y-luajit-2.1.0-beta3-4589430/share/lua/5.1/?/init.lua
        /nix/store/5xi6lhgn081qln2nhlbbfbgfmwqj39fp-lua5.1-posix-34.0.4/share/lua/5.1/?.lua
        /nix/store/5xi6lhgn081qln2nhlbbfbgfmwqj39fp-lua5.1-posix-34.0.4/share/lua/5.1/?/init.lua
        /nix/store/cch41drqwv8xis669j5fw2jx61655yr3-lua5.1-std.normalize-2.0.2-1/share/lua/5.1/?.lua
        /nix/store/cch41drqwv8xis669j5fw2jx61655yr3-lua5.1-std.normalize-2.0.2-1/share/lua/5.1/?/init.lua
        /nix/store/zrarsvfma3zfc00dg99lfq3s0p163yv9-luajit-2.1.0-beta3/share/lua/5.1/?.lua
        /nix/store/zrarsvfma3zfc00dg99lfq3s0p163yv9-luajit-2.1.0-beta3/share/lua/5.1/?/init.lua
        /nix/store/cajhw66f9i34wbl6nd212xv2rrjb2ahk-lua5.1-std._debug-1.0.1-1/share/lua/5.1/?.lua
        /nix/store/cajhw66f9i34wbl6nd212xv2rrjb2ahk-lua5.1-std._debug-1.0.1-1/share/lua/5.1/?/init.lua
        /home/lblasc/ae/out/share/lua/5.1/?.lua 

C MODULES:
        /nix/store/sfq7n5kfqn05j68zgbs0ricv6gfg983y-luajit-2.1.0-beta3-4589430/lib/lua/5.1/?.so
        /nix/store/5xi6lhgn081qln2nhlbbfbgfmwqj39fp-lua5.1-posix-34.0.4/lib/lua/5.1/?.so
        /nix/store/zrarsvfma3zfc00dg99lfq3s0p163yv9-luajit-2.1.0-beta3/lib/lua/5.1/?.so
        /nix/store/x817q3rnifg56lnq9pfgnacd5z2qlq2s-lua5.1-bit32-5.3.0/lib/lua/5.1/?.so
```


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-47-generic, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.1`
 - channels(lblasc): `""`
 - channels(root): `"nixpkgs-19.09pre175347.02bb5e35eae"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60469
