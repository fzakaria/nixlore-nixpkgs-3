From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] journaldriver: 1.0.0 -> 1.1.0
Date: Tue, 09 Oct 2018 12:09:10 +0000
Message-ID: <48106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48106
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* new upstream release
* upstream repository has moved, URLs changed accordingly

The [new release](https://github.com/tazjin/journaldriver/releases/tag/v1.1.0) includes an important workaround/fix for [an issue](https://github.com/tazjin/journaldriver/issues/2) that could cause log-forwarding to fail after service restarts due to invalid journal cursors being persisted.

Journaldriver was included in 18.09 - is it possible to get this version bump backported for that fix?

---------

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48106
base-commit: 27a24680ea76283f01a0318ff7d8b1d2e1dcd60e
