From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: init at 0.6
Date: Tue, 21 Mar 2017 21:45:43 +0000
Message-ID: <20607.c288229127@nixpkgs.nixlore.dev>
In-Reply-To: <20607@nixpkgs.nixlore.dev>
References: <20607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20607#issuecomment-288229127
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I took a quick test at building this (v0.6).
It does find Lua lib and builds the bin by replacing your `buildPhase` with :
```nix
makeFlags = [
  "LUA_INCLUDE=${lua52Packages.lua}/include"
  "LUA_LIB=${lua52Packages.lua}/lib/liblua.so"
];
```

But then it fails running the tests (end of the Makefile) :
```bash
TEST tests/apply-markup.lua
Lua error: [string "src/lua/_prologue.lua"]:54: read from undefined local 'loadstring'
stack traceback:
        [C]: in function 'error'
        [string "src/lua/_prologue.lua"]:54: in function '__index'
        [string "src/lua/xpattern.lua"]:27: in main chunk
make: *** [Makefile:458: .obj/lj_n/tests/apply-markup.lua.passed] Error 1
builder for ‘/nix/store/f0hmpdaam62amw10mld7cqawvwr819yc-wordgrinder-0.6.drv’ failed with exit code 2
error: build of ‘/nix/store/f0hmpdaam62amw10mld7cqawvwr819yc-wordgrinder-0.6.drv’ failed
```

I haven't tried building the latest master though.

Plus : I'm pretty sure the generic builder already set `--PREFIX=$out` so the `installPhase` may be redundant.
