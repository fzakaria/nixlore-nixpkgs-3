From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP: allow bgSupport for windowManagers as well
Date: Sat, 27 May 2017 14:35:46 +0000
Message-ID: <26156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26156
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

see #25978 

I'd like to have some configurable background for windowManagers as well.

This isn't mergable right now, here's a TODO list:

- [x] basic implementation for background-image support
- [ ] test windowManagers
  - [x] i3
  - [ ] XMonad
  - [x] ~Awesome~ :warning: No support for backgrounds with `feh`
  - ...
- [ ] allow directory as well (using `feh --randomize` for multiple backgrounds)
- [x] avoid code duplication (this is stolen from `display-managers/default.nix`, could be moved into a general function to avoid duplicated code)
- [ ] beautify commit history
- [ ] fix merge conflict
- [ ] confirm that desktopManagers still work

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26156
base-commit: 6b999f3c42607342231b6fe119fcf0f934f40fd8
