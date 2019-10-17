From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awesome: Make sure it compiles with luajit
Date: Thu, 17 Oct 2019 16:12:54 +0000
Message-ID: <71292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71292
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Say a user wishes to have a derivation of awesome that will use `luajitPackages` instead of the default `lua52Packages`, he will probably use the following overlay:
```nix
self: super:

{
  awesome = super.awesome.override {
    luaPackages = super.luajitPackages;
  };
}
```
But, that will lead him to the following build error:
```
-- Could NOT find Lua (missing: LUA_LIBRARIES) (found version "5.1.4")
CMake Error at awesomeConfig.cmake:70 (message):
  Could not find Lua.  See the error above.

  You might want to hint it using the LUA_DIR environment variable, or set
  the LUA_INCLUDE_DIR / LUA_LIBRARY CMake variables.
Call Stack (most recent call first):
  CMakeLists.txt:33 (include)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/9lm5fh1ij4rxh2qmi1c5q9a3v8hmk145-awesome-4.3.drv' failed with exit code 1
error: build of '/nix/store/9lm5fh1ij4rxh2qmi1c5q9a3v8hmk145-awesome-4.3.drv' failed
```
Applying this patch fixes this error and it will allow to easily build a working derivation of Awesome that uses LuaJIT.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @lovek323
cc @rasendubi
cc @ndowens

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71292
base-commit: ab42edccc2d5f3f677a56e70e2a751d5034587b7
