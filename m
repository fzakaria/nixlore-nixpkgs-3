From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bspwm module: refactor
Date: Sun, 13 Nov 2016 15:52:50 +0000
Message-ID: <20384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20384
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make bspwm module more "standard", and avoid duplication of code.

Contents:

- removal of `bspwm-unstable` module in favor of `services.xserver.windowManager.bspwm.package`
- new options:
  - `bspwm.package` to select which bspwm package to use
  - `bspwm.configFile` to set the bspwm configuration file
  - `bspwm.sxhkd.package` to select which sxhkd package to use
  - `bspwm.sxhkd.configFile` to set the sxhkd configuration file
- removal of `startThroughSession` and `sessionScript` options as `${pkgs.bspwm}/bin/bspwm-session` does not exists anymore

cc @cedeel @Adjective-Object 

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20384
base-commit: f9611cefc0a045d4e9a1b2d489e3c703fa70edad
