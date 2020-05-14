From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccls: Use latest llvmPackages
Date: Thu, 14 May 2020 22:12:42 +0000
Message-ID: <87848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87848
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

In order to decrease overall closure size and to align with Nixpkgs' policy regarding the issue, packages which can work with the latest version of `libfoo` should use the latest version of it, even if `libfoo` points to `libfoo2` while there's also `libfoo3` available. This is influential on closure size in the following scenario:

- A user installs Program A which depends on `libfoo`.
- `libfoo` points to `libfoo2`.
- There's also a `libfoo_latest` which points to `libfoo3`.
- The user installs Program B which depends on `libfoo_latest` which is `libfoo3`.
- Program A can work with both `libfoo3` and `libfoo2`.

The result of this somewhat common pattern is that the user has both `libfoo2` and `libfoo_latest` in their store, but it's not necessary because Program A _can_ use `libfoo_latest` instead.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87848
base-commit: 4cd605f3ca0dffe481e9aad8984d8cd2f62456d1
