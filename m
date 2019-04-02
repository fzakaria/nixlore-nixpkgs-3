From: "Meptl" <Meptl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xonsh: 0.8.3 -> 0.8.12
Date: Tue, 02 Apr 2019 17:17:00 +0000
Message-ID: <58824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58824
X-GitHub-Login: Meptl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * Expanded unit tests.
 * Added pytest-rerunfailures due to flaky tests.

###### Motivation for this change
Failing hydra build.
https://hydra.nixos.org/build/91523333
/cc https://github.com/NixOS/nixpkgs/issues/56826

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

###### Tests
~~Note that to build this with a local master you need a small edit to pytest-rerunfailures. Add pytest to checkInputs. See part of https://github.com/NixOS/nixpkgs/pull/58710.~~ <- PR released
 * nix-build -A xonsh
 * nix-shell -I nixpkgs=/path/to/nixpkgs xonsh --pure -p xonsh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58824
base-commit: 05a53ecd827c5910e34171e7681c56913b29add1
