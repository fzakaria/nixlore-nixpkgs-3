From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] argp-standalone: init at 1.3
Date: Sat, 20 Oct 2018 07:20:52 +0000
Message-ID: <48738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48738
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This library ships the `argp.h` header for the argparse lib. Lack of it can result in build issues with certain packages on Mac (notably, the [goxel nixpkg](https://github.com/NixOS/nixpkgs/pull/33882) fails on macOS builds partly because of lack of `argp.h`).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

- can't currently run `nix path-info -S` on macOS - returns error on master.
- this library is also available for linux (which is why I wrote the conditional fetchpatch), but I can't test it there. I suspect that [these patches](https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-libs/argp-standalone/files?id=cb196546c62e9894a46900e8078f753388d4cc1a) will be required to get it compiling on linux.
- this PR includes a commit I made adding myself to the maintainers list, hope that's ok.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48738
base-commit: ceb0ce849fe01fcbc221e3b978a0744bf3735752
