From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] openmpi: 3.1.3 -> 4.0.0
Date: Tue, 29 Jan 2019 10:43:57 +0000
Message-ID: <54877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54877
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This update removes some deprecated MPI-1 symbols. This breaks some applications still using these outdated symbols. Fortunately it is a simple function name change in most cases.

Upgrade guide: https://www.open-mpi.org/software/ompi/major-changes.php
Removed symbols: https://www.open-mpi.org/faq/?category=mpi-removed

CC potentially affected maintainers @costrouc @abbradar @bzizou

###### Things done

* Add upstream patch to `mpi4py`
* patch deprecated functions in `scalapack`
* Add upstream patch to `globalarrays`
* Add upstream patches to `hfd5-mpi`
* added an entry to the release notes

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
       -> ~+3MB
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54877
base-commit: bd3fdc99e365482db5ba81a6b5a26246cbf4bacc
