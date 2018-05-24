From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lua packages: add init.lua to modules search path
Date: Thu, 24 May 2018 13:55:25 +0000
Message-ID: <41023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41023
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some lua modules are loaded from directories and they need `.../?/init.lua` in LUA_PATH.

Currently luaposix is affected by this, example:
```
$ nix-shell -p luaPackages.luaposix
$ lua -e 'local posix = require "posix"'
lua: (command line):1: module 'posix' not found:
        no field package.preload['posix']
        no file '/nix/store/6ajbqh4d8gwsqc8bhhmbwh42pm8067lq-lua5.2-posix-34.0.4/share/lua/5.2/posix.lua'
        no file '/nix/store/7ri66nfliqwz9y5psnan20x7qhr79p4n-lua5.2-std.normalize-2.0.1/share/lua/5.2/posix.lua'
        no file '/nix/store/zirr21mk3bsfd5hhdcrrgfw32m2c44vb-lua5.2-std._debug-1.0/share/lua/5.2/posix.lua'
        no file '/nix/store/6ajbqh4d8gwsqc8bhhmbwh42pm8067lq-lua5.2-posix-34.0.4/lib/lua/5.2/posix.so'
        no file '/nix/store/6kqsclvf3acm3ivyf53cbq7p0j9lf114-lua5.2-bit32-5.3.0/lib/lua/5.2/posix.so'
stack traceback:
        [C]: in function 'require'
        (command line):1: in main chunk
        [C]: ?
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41023
base-commit: 8f71ce7e80caad32bfd4e85fb67c4e9fbca5a82d
