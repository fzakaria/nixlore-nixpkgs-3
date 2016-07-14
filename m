From: "hakuch" <hakuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opam, aspcud: init packages for external solver
Date: Thu, 14 Jul 2016 03:04:53 +0000
Message-ID: <16938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16938
X-GitHub-Login: hakuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The [opam](https://opam.ocaml.org/) package manager depends on external solvers to solve packaging constraints.

While in theory opam can attempt to satisfy constraints with its internal solver, in practice, even having a small handful of packages installed can lead to time-outs.

Aspcud is the best supported and most popular external solver for opam, but, unlike opam, was not packaged with nixpkgs.

Aspcud depends on two complementary package: clasp, and gringo.

The patch to gringo was necessary to get it to compile (the code used `std::pow` without including `<cmath>`). Likewise, aspcud needs to be compiled with an older version of Boost.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16938
base-commit: c513e2ab39bac74dba9c57057805fa53b0765d6f
