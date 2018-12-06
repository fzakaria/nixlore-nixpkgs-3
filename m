From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix: add binaryTarball derivation
Date: Thu, 06 Dec 2018 16:50:33 +0000
Message-ID: <51626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51626
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy (and adapt a little) the `binaryTarball` derivation found in `nix`'s `release.nix`:
https://github.com/NixOS/nix/blob/4aee93d5ce6cf77e314e93074b9da1dcff8979e9/release.nix#L115

`binaryTarball` is useful for cross-compiling `nix`:
```
nix build nixpkgs.pkgsCross.armv7l-hf-multiplatform.nix.binaryTarball
```
Which builds a `result/nix-2.1.3-armv7a-linux.tar.bz2`
packing an `install` script which will create a nix store
and most importantly register in it the closure of the `nix` package
(using `nix-store --load-db`).

NOTE: the tarball can be quite bigger than expected (~450Mo), mainly because `gcc` is not stripped by default when cross-compiling.

###### Motivation for this change
Cross-compiling `nix` (eg. for ARM) and packing everything needed to install it in a tarball.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51626
base-commit: a74c463a4582c3a7687cf1311eca80b2c67a3071
