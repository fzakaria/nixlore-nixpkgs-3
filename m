From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modules/alertmanager: add clusterAdvertiseAddress option
Date: Sat, 18 Aug 2018 12:18:49 +0000
Message-ID: <45302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45302
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is https://github.com/NixOS/nixpkgs/pull/45191 which I closed accidentally by rebasing my fork's master onto `nixos-unstable`, sorry about that.  I don't know why it says it was merged, because there should have been nothing to merge.

Alertmanager fails to start when the memberlist library cannot find any private IP addresses on the system.  This is a safeguard to avoid exposing cluster ports over the internet unintentionally.  The workaround is to pass the --cluster.advertise-address argument to AlertManager.

See also:
https://github.com/prometheus/alertmanager/pull/1437
https://github.com/prometheus/alertmanager/issues/1434

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45302
base-commit: 6bc625ada9a0879b417e6ecaa48254511861f868
