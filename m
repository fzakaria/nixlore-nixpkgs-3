From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [WIP] Enable testing in core scientific python libraries and move to github as src
Date: Wed, 24 Jul 2019 17:55:07 +0000
Message-ID: <65344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65344
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are several motivations for this PR.

Packages I am focusing on: numpy, scipy, numba, dask, sympy, matplotlib, and a few others.

1. I've noticed that many of the core python scientific libraries in nix are not being currently tested and the derivations could be cleaned up
2. (Selfish intention) Right now I am running downstream testing for the major python scientific libraries with hydra. https://hydra.aves.io/jobset/python-downstream-testing/master. I am testing to see if any commits on master from these major packages affect packages that depend on them. This is hard to do if the nixpkgs derivation is not based on the repository instead of sdist.

Questions/Opinions

1. After doing some of this work. I am under the impression that if it is a well maintained project we should almost always prefer to use the git repository instead of the sdist. This guarentees tests being available and allows the user to override a package to a git commit that does not have a git tag.
2. Is there a prefered amount of time that tests should run in? For example numba and sympy both take around an hour for the full test suite.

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
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65344
base-commit: 23a3256ee1ece61eeb4e9a9a1fb6131b35e86abc
