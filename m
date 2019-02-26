From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meta issue about lua ecosystem progress
Date: Tue, 26 Feb 2019 05:47:33 +0000
Message-ID: <56398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56398
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Meta issue about changes to how lua is handled in nixpkgs (obsoletes https://github.com/NixOS/nixpkgs/pull/33903).

Possibie improvements
- [ ] rename lua5_1 into lua51 etc to do as python packages. It would also improve consistency within lua, we have lua5_1 and lua51Packages
- [x] improve cmake based luarocks packages https://github.com/luarocks/luarocks/issues/1160 (waiting for structured attributes) not sure that's needed anymore since luarocks maintainers dont really encourage it
- [x] speed up maintainers/scripts/update-luarocks (cache rocks/rockspec)
- [x] support the different luarocks mirror
- [x] add luarocks to the generated ones (and rename the current one to luarocks-bootstrap ?)
- [x] ~~implement a lua.mkDerivation~~
- [x] rewrite the interpreters to share more code (python-like)
- [ ] unify the getLuaPathList / getLuaPath / setuphook (between buildLuaPackage / buildLuaRocks
- [x] add propagatedBuildInputs to the generated luarocks config `external_deps_dirs = {}`  (https://github.com/luarocks/luarocks/wiki/Paths-and-external-dependencies)
- [ ] ~~ export/use version specific variables such as LUA_PATH_5_2/LUAROCKS_CONFIG_5_2 ~~ (wont do but someone feel free to pickup)
- [x] let luarocks check for dependencies via exporting the different rocktrees in temporary config as is kind of done in torch-distro.nix
- [x] remove the luarocks warning about different folder owners 
- [ ] a better way to tell luarocks where to look for buildInputs https://github.com/luarocks/luarocks/wiki/Platform-agnostic-external-dependencies
Here is an upstreaming roadmap:
- [ ] convert packages to use lua.withPackages /wrapLuaPrograms
  - [x] mudlet/mpv/vis (Feel free to pick commits from https://github.com/teto/nixpkgs/tree/lua_envs and merge them yourself, I have no time to do it at the moment
  - [ ] vis https://github.com/NixOS/nixpkgs/pull/62762
  - [x] prosody
  - [ ] knot-resolver
  - [ ] lumail
  - [x] ~~quvi~~ (https://github.com/NixOS/nixpkgs/pull/269966)
  - [x] neovim
  - [ ] luakit
- [x] convert some packages to luarocks-based packaging (https://github.com/NixOS/nixpkgs/pull/55747)
- [x] ~~move packages from torch-distro.nix to the generated ones https://github.com/NixOS/nixpkgs/pull/81173~~
- [x] update documentation https://github.com/NixOS/nixpkgs/pull/55302
- [x] leverage the rockspec version 3 to run tests for lua packages
- [x] remove the use of `with self;` in generated-packages.nix . I have a (messy) working prototype at https://github.com/teto/nixpkgs/commit/dde3bd2aa83b367b3cac39177e928c5576f8e3c0
- [x] deal with strange packages like cqueue that have one rockspec per interpreter https://github.com/NixOS/nixpkgs/commit/c01fe375ca192395af8ae8c575ff8eaa79ed03d8#commitcomment-32572249
- [x] added luarocks autocompletion
- [ ]  `externalDeps` should be expressed as a luarocksConfig to avoid nix-specifc lingo 
- [ ] While investigating how to reconcile vim plugins and lua packages, I found out the luarocks config entry
`lua_modules_path = ""` that creates a flat hierarchy and could reduce the number of nested folders in our nix packages. Investigate its usage.
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56398
