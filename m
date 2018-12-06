From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: add armv7a-linux system
Date: Thu, 06 Dec 2018 17:07:33 +0000
Message-ID: <51628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51628
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When building `nix` for ARM like this:
```
nix build nixpkgs.pkgsCross.armv7l-hf-multiplatform.nix
```
And installing it on a Cubieboard2, using https://github.com/NixOS/nixpkgs/pull/51626 .
One gets an `"armv7a-linux"` system, not an `"armv7l-linux"`.
```
% nix-instantiate --eval -E "(import <nixpkgs> {}).system"
"armv7a-linux"
```
I don't know the difference, nor the meaning of this "a" (maybe "android"?),
which maybe comes from `armv7l-hf-multiplatform.gcc.arch = "armv7-a"` in  `lib/systems/platforms.nix`.
This patch treats `"armv7a-linux"` like `"armv7l-linux"` in order to let nixpkgs find `libc` in nixpkgs:
```
% nix-instantiate --eval -E "(import <nixpkgs> {}).stdenv.cc.libc.name"
"glibc-2.27"
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51628
base-commit: a74c463a4582c3a7687cf1311eca80b2c67a3071
