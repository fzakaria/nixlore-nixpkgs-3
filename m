From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] [RFC] get lua support closer to python
Date: Mon, 15 Jan 2018 15:53:03 +0000
Message-ID: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

My motivation is to be able to run neovim tests/plugins which rely on lua.
This PR can import a whitelist of packages (rockspec and src.rock) from luarocks automatically into nixpkgs.

###### Things done

Delegate lua packages handling to luarocks, similar to what python can do with pipy.

i have forked luarocks to generate a list of nix derivations from luarocks packages
https://github.com/teto/luarocks/tree/nix (needs cjson) and then run with `luarocks nix [--server=SERVER] PKG_NAME`

Right now, buildLuarocksPackage works with luarocks rocks (*.src.rock files = a zip archive with a rockspec describing the package + the source code) and rockspecs.

Possibie improvements
- [ ] add propagatedBuildInputs to the generated luarocks config `external_deps_dirs = {}`  (https://github.com/luarocks/luarocks/wiki/Paths-and-external-dependencies)
- [ ] export/use version specific variables such as LUA_PATH_5_2/LUAROCKS_CONFIG_5_2
- [ ] let luarocks check for dependencies via exporting the different rocktrees in temporary config as is kind of done in torch-distro.nix
- [x] remove the luarocks warning about different folder owners
- [ ] a better way to tell luarocks where to look for buildInputs https://github.com/luarocks/luarocks/wiki/Platform-agnostic-external-dependencies
Here is an upstreaming roadmap:
- [x] update luarocks https://github.com/NixOS/nixpkgs/pull/54454
- [x] add lua.withPackages https://github.com/NixOS/nixpkgs/pull/54460
- [ ] convert packages to use lua.withPackages
  - [x] neovim / mpv https://github.com/NixOS/nixpkgs/pull/55266
  - [x] add wrapLua
  - [ ] mudlet/mpv/conky/vis/quvi/sile/prosody/crawl (Feel free to pick commits from https://github.com/teto/nixpkgs/tree/lua_envs and merge them yourself, I have no time to do it at the moment
- [x] convert some packages to luarocks-based packaging (https://github.com/NixOS/nixpkgs/pull/55747)
- [x] update documentation https://github.com/NixOS/nixpkgs/pull/55302

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33903
base-commit: a5de41088031e6d3d4f799ef3964317a74e72169
