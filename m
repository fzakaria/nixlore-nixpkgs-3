From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Fri, 05 Jul 2019 12:12:58 +0000
Message-ID: <63108.c508739008@nixpkgs.nixlore.dev>
In-Reply-To: <63108@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#issuecomment-508739008
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat As @teto pointed to, the issue is that `buildLuarocksPackage` and `buildLuaPackage` use different setup hooks, and they populate different variables (`NIX_LUA_PATH/CPATH` and `LUA_PATH/CPATH`, respectively). This was always a problem with the `buildLuarocksPackage` derivations, it just became more obvious now that almost all Lua derivations are using that.

Personally, I think I would prefer converging on the `NIX_`-prefixed variables, because making use of them is explicitly opt-in. But, that isn't in line with the existing use of similar search path variable hooks (e.g. the Python setup hook directly sets `PYTHONPATH`), so I believe the correct fix here is:
- Consolidate both setup hooks into one
- Set and use the `LUA_PATH` and `LUA_CPATH` variables, not the `NIX_`-prefixed ones

Thoughts?

*: Although the given example is a tad odd... `luaPackages.http` shouldn't have a LUA_PATH entry, because it doesn't have any Lua lib files (there's a check in both setup hooks for the presence of the directory). It does have Lua shared objects, though, so it should have a LUA_**C**PATH entry. Typo?
