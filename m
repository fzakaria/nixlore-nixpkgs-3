From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaJIT: cannot override version & packages
Date: Mon, 06 May 2019 11:24:55 +0000
Message-ID: <60469.c489587238@nixpkgs.nixlore.dev>
In-Reply-To: <60469@nixpkgs.nixlore.dev>
References: <60469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60469#issuecomment-489587238
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to solve the issue, #59919 didn't cause the problem, real problem was in my overrides all along, #57945 just triggered the issue.

I didn't pass the overridden luajit interpreter to packages, so they used original luajit.
Adding `self = myluajit;` to `override { }` solved the problem.

Working example:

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
    self = myluajit;
    packageOverrides = self: super: rec {
      rapidjson = super.callPackage ./pkgs/development/lua-modules/rapidjson { };
    };
  };
in stdenv.mkDerivation {
 name = "luaapp";
 buildInputs = [ myluajit myluajit.pkgs.luaposix ];
}
```

Thanks!
