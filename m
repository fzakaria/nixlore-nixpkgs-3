From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically generate LUA_PATH
Date: Sat, 30 Sep 2017 15:18:23 +0000
Message-ID: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've been working towards better lua support in nixos (automatic export of LUA_PATH/LUA_CPATH so that it doesn't have to be done for each derivation as it is now). The start was pretty rough but I have now a better understanding of the building process.
When I do this, I would like LUA_CPATH to be set automatically so that lua can correctly `require "cjson"` when doing `nix-shell ~/nixpkgs2 -p lua52Packages.cjson lua`.
So far my `buildLuaPackage` function has lua as a `propagatedBuildInputs` so the previous command should install lua. My lua interpreter has a `setupHook` that runs a script which should populate the LUA_PATH  via:
`envHooks+=(addToLuaPath)`.
The problem is that the hook iterates over buildInputs of the lua package and thus don't scan the lua52Packages.cjson folder (since it's not a buildInput of lua). I am not sure how to cleanly solve this. 

Having cjson adding itself to lua as a buildInput would mean recompiling lua depending on the derivations which is bad. I wonder if cjson could add itself to the lua passthrough and then use this in the hook ? 
I believe python generates some kind of an environment but I am not sure really.

NB: the code is here https://github.com/teto/nixpkgs/tree/luafix but not sure that would help. It's a fucking mess. Most interesting files are mk-lua-package and 5.2.nix and the lua hooks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29957
