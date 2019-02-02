From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lxd: fix sh not in path
Date: Sat, 02 Feb 2019 08:49:24 +0000
Message-ID: <55073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55073
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`lxd` networking is broken in nixos. On initial setup with `lxd init` it works because when running lxd directly `sh` is in PATH. Running `lxd network edit` afterwards fails.
The problem is `sh` is not in `PATH` and `lxd` is not using `/bin/sh` as can be seen here https://github.com/lxc/lxd/blob/master/lxd/iptables.go#L97.

###### Things done
~In this PR I add `/bin/` to the PATH available for the `lxd` wrapper.~
Added bash to makeBinPath to provide `sh` executable t lxd.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/55073
base-commit: bdc70034399d3863d7c4f0f4351efe3a8c606c50
