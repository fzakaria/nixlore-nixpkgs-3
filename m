From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/slurm: Improve slurm configuration options and features.
Date: Fri, 01 Jun 2018 22:46:44 +0000
Message-ID: <41377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41377
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
On the way to achieve the full potential of Slurm.
Some cleanup in the module to allow for secondary configure files (e.g. cgroup.conf) that need to be in the same directory as slurm.conf. Added more libraries to the packages. Slurm can now run X11 support natively. The man pages are now available when slurm services are enabled in the module.

CC @joachifm @lsix @jagajaga
###### Things done
Summary of changes:
* add freeipmi to get power meter readings
* readline support for scontrol
* libssh2 support for native X11 support
* Add note to enableSrunX11 in module
* fix hwloc support (was not detected by configure)
* Add man pages to wrapedSlurm
* Added extraPlugstackConfig parameter. User supplied spank modules are possible
* Added option enableStools (submit jobs from host with no daemon enabled)
* Added cgroup.conf to module
* Update test, add pure submit host to test 'enableStools'

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
Test runs (`nixos/tests/slurm.nix`), tested the cgroup feature on a life system (by backporting to 18.03)
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41377
base-commit: e126a8c8a5a45fc42822a2d90131c8cae1e4357d
