From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] treewide: Introduce stdenv.cc.bintools
Date: Wed, 18 Oct 2017 18:29:33 +0000
Message-ID: <30549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30549
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Rather than refer to `gcc` or `clang` directly, we refer to `stdenv.cc`. But instead of doing the same thing for binutils, we fake `binutils` on Darwin, and expose `binutils-raw`. This introduces `stdenv.cc.bintools` for consistency.

Also, to be correct for cross, tools like compilers that use binutils/cctools at *run* time should depend on `__targetPackages.stdenv.cc.bintools`. This sort of weird, effectively referring to the same stage as the "next stage's previous stage", but I can't think of a better way.

This was made from https://github.com/NixOS/nixpkgs/pull/30484, which now depends on this. It just adds the `stdenv.cc.binutils` for now. Then down the road (along with other changes), `binutils-raw` can become `binutils` without changing anything.

###### Things done

Almost no hashes are changed by this PR.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s) by CI
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @bgamari

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30549
base-commit: 30f6d630f1908d05da1d22aff80c489f3c09652d
