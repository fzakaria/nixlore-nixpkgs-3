From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openblas: fix aarch64 build
Date: Sat, 30 Mar 2019 16:56:56 +0000
Message-ID: <58589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58589
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes https://github.com/NixOS/nixpkgs/issues/56949

Attempt to fix the openblas breakage on aarch64
https://github.com/NixOS/nixpkgs/pull/56216

If we are not cross compiling then openblas expects:
* on x86_64 `NO_BINARY_MODE=`
* on aarch64 `NO_BINARY_MODE=0`

using the `toString` to translate the value for `NO_BINARY_MODE` is wrong here
since `mkMakeFlagValue` is supposed to translate bools to string in the right way.

Needs backport to 19.03

CC @dtzWill

See also: ZHF 19.03, https://github.com/NixOS/nixpkgs/issues/56826

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58589
base-commit: 4d4b67b65e831159430a036f64d323e3cc007701
