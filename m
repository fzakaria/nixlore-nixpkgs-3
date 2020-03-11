From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fenics: Fix and update
Date: Wed, 11 Mar 2020 23:15:14 +0000
Message-ID: <82356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82356
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR:
- Fixes #75886
- Bumps to the newest release
- Enables fenics on Linux
- Adds a NixOS test that shows the JIT compilation using whatever gcc is on $PATH works.

It **doesn't** however:
- Enable the following backends: parmetis, petsc, slepc, trilinos
- Provide a NixOS test that makes use of MPI (this actually doesn't work because of the missing backends. Got some WIP here: https://github.com/knedlsepp/nixpkgs/tree/fenics-mpi)

I want to expand on the test once I can get the remaining backends working. I do however think the changes are already "good enough" to the extent that they warrant a merge.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82356
base-commit: 2220060133512405fb015f0c0f195a4e6c4dd6eb
