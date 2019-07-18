From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mathematica: 11.3.0 -> 12.0.0
Date: Thu, 18 Jul 2019 16:48:12 +0000
Message-ID: <65031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65031
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This pull request incorporates ideas from #63843 and #63620. It intends to upgrade Mathematica to 12.0.0.

I tried many many ways to adopt `autoPatchelfHook`, and all of them failed. Some definitions require old packages that are missing/already obsolete in Nixpkgs and hence cannot be built. Some definitions can be built, but the resulting executable either fails to run by relocation error, or crashes by segmentation fault. Also, manually debugging definitions is a rather painful process: every change typically requires 10-20 minutes of building, and it is not guaranteed to be successful.

Thus IMHO keeping the current `preFixup` definition is an acceptable way of providing 12.0 by now. An ideal way would be to write a program to analyze the (complex) dependencies of Mathematica and auto-generate definitions for every version, but this cannot be done easily and quickly for 12.0.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65031
base-commit: d3e363605096e5269ba62971f968e6aab062603b
