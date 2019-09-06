From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] remove prometheus 1
Date: Fri, 06 Sep 2019 20:12:53 +0000
Message-ID: <68221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68221
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Prometheus 1 is no longer developed and should not be used anymore.

###### Things done
The package `prometheus_1` was removed, `prometheus_2` is now called `prometheus` and I added myself as maintainer for it.
The module `services.prometheus2` now takes `services.prometheus`'s place, allowing for an easy transition of users with an existing Prometheus 2 setup. With this approach Prometheus 1 users might either run into evaluaton errors or just end up with a fresh Prometheus 2 database next to their old Prometheus 1 database. In a szenario where they did not read the release notes before upgrading, this should not cause data loss with the default module configuration but might be an unpleasant (however still long overdue) transition.
The test for Prometheus 1 is now obsolete, so the one for Prometheus 2 takes its place.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @fpletz, @basvandijk, @lheckemann, @disassembler

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68221
base-commit: d42ed9b401666e905f797a5f994264a0942fad97
