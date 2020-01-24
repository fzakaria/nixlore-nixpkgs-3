From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.fluidasserts: 20.1.28253 -> 20.1.33141
Date: Fri, 24 Jan 2020 03:19:51 +0000
Message-ID: <78401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78401
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

this version includes some terraform checks and frees the hard dependency on specific versions of azure packages

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
[nix-shell:~/Documents/nixpkgs]$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
 * [new branch]              master     -> refs/nixpkgs-review/0
$ git worktree add /home/kamado/.cache/nixpkgs-review/rev-5e4870a0040bfd76f2b0b43120662e7ceb5e0c3d/nixpkgs 385b9aee085b6c5af25f843eb577b14d2b029748
Preparing worktree (detached HEAD 385b9aee085)
HEAD is now at 385b9aee085 Merge pull request #78338 from r-ryantm/auto-update/qtutilities
$ nix-env -f /home/kamado/.cache/nixpkgs-review/rev-5e4870a0040bfd76f2b0b43120662e7ceb5e0c3d/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 5e4870a0040bfd76f2b0b43120662e7ceb5e0c3d
Updating 385b9aee085..5e4870a0040
Fast-forward
 pkgs/development/python-modules/azure-storage-file-share/default.nix | 41 ++++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/fluidasserts/default.nix             | 25 +++++++++++++++--------
 pkgs/development/python-modules/pyhcl/default.nix                    | 46 +++++++++++++++++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix                                   |  4 ++++
 4 files changed, 108 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/azure-storage-file-share/default.nix
 create mode 100644 pkgs/development/python-modules/pyhcl/default.nix
$ nix-env -f /home/kamado/.cache/nixpkgs-review/rev-5e4870a0040bfd76f2b0b43120662e7ceb5e0c3d/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/kamado/.cache/nixpkgs-review/rev-5e4870a0040bfd76f2b0b43120662e7ceb5e0c3d/build.nix
[1/1/3 built, 0.0 MiB DL] building python3.7-fluidasserts-20.1.33141 (installCheckPhase): test/test_cloud_aws_cloudform * [new branch]              master     -> refs/nixpkgs-review/0
[3 built, 0.0 MiB DL]
4 package built:
fluidasserts python37Packages.azure-storage-file-share python37Packages.pyhcl python38Packages.pyhcl
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78401
base-commit: e1e7da465b45c3de1c3cf7011825476bc1eef0dc
