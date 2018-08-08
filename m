From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] material science packages (init and update): lammps, python - ase, pymatgen-lammps, lammps-cython, dftfit
Date: Wed, 08 Aug 2018 20:03:53 +0000
Message-ID: <44752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44752
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to be able to do all my research using `nix` for the package management on hpc clusters. To do this I need to package `dftfit` which has many dependencies. With this work my package is now available.

###### Things done

 - lammps: 16Feb16 -> patch_2Aug2018
 - pythonPackages.ase: init at 3.16.2
 - pythonPackages.pymatgen-lammps: init at 0.4.5
 - pythonPackages.lammps-cython: init at 0.5.7
 - pythonPackages.dftfit: init at 0.4.11
 - pythonPackages.pygmo: init at 2.8
 - pagmo: init at 2.8
 - pythonPackages.pathlib: refactor move to `python-modules`
 - pythonPackages.docutils: refactor move to `python-modules`
 - pythonPackages.pytest-benchmark: init at 3.1.1
 - pythonPackages.statistics: init at 1.0.3.5
 - pythonPackages.py-cpuinfo: init at 4.0.0

All packages pass with sandbox and work with python 2.7, 3+ if compatible. Every attempt was made to make all tests run and pass. But each package was checked to make sure that it worked.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44752
base-commit: eed3f083b6b8363a3da8fae3a84f8f1dd87d4bd1
