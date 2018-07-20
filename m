From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] perl-cross: 1.1.8 -> 1.2, needed for newer perl versions
Date: Fri, 20 Jul 2018 18:01:04 +0000
Message-ID: <43858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43858
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.1.8 does not support the versions of perl in-tree.

As a result cross-compiling fails at perl which
blocks quite a few things :).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Mostly tested that this builds, with bias towards musl platforms O:).

Things like:

* `$ nix build -f . pkgsCross.musl64.perl -o perl-cross-musl64`
* `$ nix build -f . pkgsCross.aarch64-multiplatform-musl.perl -o perl-cross-aarch64`

cc @shlevy in case there's anything in particular that should be tested...?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43858
base-commit: 55a12c97635868a45e1f9383d64389036a240b3f
