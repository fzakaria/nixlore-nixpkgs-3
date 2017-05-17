From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lua packages: propagate libs with a setupHook
Date: Wed, 17 May 2017 03:04:54 +0000
Message-ID: <25846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25846
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LUA_PATH and LUA_CPATH variables are needed to load libraries. Export them with a setupHook.

This allows using installed libraries directly, e.g.,

nix-shell -p lua -p luaPackages.cjson --command "lua -e '(require \"cjson\").encode(1)'"

Also fixes some indentation in the lua-modules/generic/default.nix
file as it was inconsistent.

###### Motivation for this change

Using lua libraries without having to update LUA_PATH and LUA_CPATH manually.

https://github.com/NixOS/nixpkgs/issues/25830

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` See below for breakages.
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The failures are either broken or not visible on hydra.nixos.org:

luajitPackages.cjson - already broken on hydra
luajitPackages.luaexpat - already broken on hydra
luajitPackages.luazip - already broken on hydra
luajitPackages.lrexlib fail - not on hydra
lua52Packages.lrexlib fail - not on hydra
luajitPackages.mpack fail - disabled on hydra
mudlet fail - disabled on hydra
lua51Packages.lrexlib fail - not on hydra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25846
base-commit: fb19aac85d9e630f3a8cd12621ff138f6a66da31
