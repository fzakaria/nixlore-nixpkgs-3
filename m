From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] [WIP] anbox: init at 2018-01-06
Date: Wed, 17 Jan 2018 06:13:23 +0000
Message-ID: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
pr for tracking

Anbox allows execution of Android apps within a lxc namespace on the host kernel.
Requires `binder` and `ashmem` kmods (included in src), in addition to application of kernel patches.

Probably need to add a NixOS module for this eventually.

Needed to add dbus-cpp (not the same as dbus-cplusplus) and a few other libraries.

~currently library commits are after Anbox, need to rebase~
_Rebased as much as possible (now anbox init is after deps). Still need to reorder to be in the following order for bisectability:_
1. libproperties
2. libprocess
3. dbus-cpp

###### Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/33970
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
