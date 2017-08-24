From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages.luacheck : init at 0.20.0
Date: Thu, 24 Aug 2017 10:21:55 +0000
Message-ID: <28531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28531
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
add lua [linter](https://github.com/mpeterv/luacheck)

I want to move this to [separated expression](https://github.com/NixOS/nixpkgs/issues/25375#issuecomment-315313691) but I have no working example to follow.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

    $ nix-shell -I nixpkgs=/nix/nixpkgs/ -p luaPackages.luacheck --run 'cat test.lua; luacheck test.lua; lua -v; lua test.lua'
    local t = 1
    T = 10

    print(t,T)
    Checking test.lua                                 2 warnings

        test.lua:2:1: setting non-standard global variable T
        test.lua:4:9: accessing undefined variable T

    Total: 2 warnings / 0 errors in 1 file
    Lua 5.2.3  Copyright (C) 1994-2013 Lua.org, PUC-Rio
    1       10

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28531
base-commit: 30b21f11dd605bfafed9ef66e2553b291fad08a0
