From: "hansjoergschurr" <hansjoergschurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] trx: init at 2018-01-23
Date: Thu, 03 Jan 2019 16:29:57 +0000
Message-ID: <53324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53324
X-GitHub-Login: hansjoergschurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds a package for a small tool allowing streaming of audio on local networks. Using the current tip of the git repository instead of the latest release because adaptions to newer versions of `ortp` were done after the release.

###### Further work

The produced binaries currently produce a `sched_setscheduler: Operation not permitted` warning since they don't have permission to enable real time scheduling. I'm not sure if this should be allowed in the package, or by the user if needed. They work just fine nevertheless.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53324
base-commit: ac91818071a04167015d2d707900abad0f6105e1
