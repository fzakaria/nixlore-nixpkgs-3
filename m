From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] cataclysmDDA: add modding interface
Date: Fri, 10 Apr 2020 02:45:38 +0000
Message-ID: <84873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR adds a basic interface to package Cataclysm DDA mods, soundpacks, and tilesets. See [this](/NixOS/nixpkgs/pull/84261#issuecomment-609071853) and [this](/NixOS/nixpkgs/pull/84261#issuecomment-609604399) comments. It also adds UndeadPeople tileset, which was dropped in the latest version bump.

Minor improvements:
- Make `cataclysm-dda-git` to be overidden correctly
- Support build of `cataclysmdda{,-git}` with `USE_XDG_DIR` flag
- Apply the troublesome locale patch dynamically

~~This PR should be merged after NixOS/nixpkgs/pull/84261.~~ DONE

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84873
base-commit: 5da2d61bd4fc0f3d7829d132dc9c809ab15f8532
