From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sway: Switch to 1.0
Date: Mon, 11 Mar 2019 16:39:33 +0000
Message-ID: <57414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57414
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### First commit (moves sway-beta to sway)

This is the result of executing:
git mv -f pkgs/applications/window-managers/sway/beta.nix pkgs/applications/window-managers/sway/default.nix
git mv -f nixos/modules/programs/sway-beta.nix nixos/modules/programs/sway.nix

And removing sway-beta from the following files:
pkgs/top-level/all-packages.nix
nixos/modules/module-list.nix

#### Second commit (manual changes)

Should be a separate commit to keep the history readable.

#### TODOs

- [x] Compare modules. Do we need a release-notes entry? -> There are a few breaking changes but Sway is probably not relevant enough and most users probably already use 1.0 or can easily update their configuration.
  - `sway-beta` introduced a package option.
  - The new module does not need any capabilities anymore and drops the `sway` group.
  - The keymap may now be specified withing Sway's configuration file (TODO: Does `XKB_DEFAULT_*` still work?)
  - `WLC_REPEAT_*` will most likely not work anymore.
  - We've removed `i3status` by default, this can break setups (should we re-add it?).
  - `swaylock` and `swayidle` are now separate packages.
  - From the [upstream release notes](https://github.com/swaywm/sway/releases/tag/1.0):
    - We have completely overhauled the codebase. Some behaviors were changed to match i3 behavior, in breaking ways. There are likely many bugs we don't know about. Your millage may vary.
    - swaygrab has been removed. For screenshots, try grim, and for video capture try wlstream
    - Experimental Nvidia support has been deprecated since its inception, and has now been removed entirely. Please use nouveau and consider future purchases from GPU vendors that support open source. Other proprietary drivers are also unsupported.
    - swaylock is now distributed separately
    - swayidle, a new idle management daemon, is available separately
- [ ] Backport to 19.03.
- [ ] Test different setups / collect feedback - are our current defaults ok?
- [x] Wait for an official patch to fix the build. -> Official patch is now applied.
- [x] Verify that `security.d/00-defaults` works correctly and review `sway-security`. -> `security.d` is irrelevant ATM ([source](https://github.com/swaywm/sway/blob/2510e3df384d9ab7b27e66c27371ec44606f5d8e/sway/config.c#L418)) and the `sway-security` man page is not in 1.0. (`config.d` is also empty.)
- [x] cc @gnidorah @Synthetica9 @colemickens

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57414
base-commit: 128d96e3c354770f44cd4ea2f93815ab66a49655
