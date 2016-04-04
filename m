From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpi4py: 1.3.1 -> 2.0.0
Date: Mon, 04 Apr 2016 15:32:43 +0000
Message-ID: <14446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14446
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Install formula was significantly simplified. There is a bug in the unitests
that is addressed at https://bitbucket.org/mpi4py/mpi4py/issues/28/test_dltestdl-test-failure
Now all tests are run and pass (previously some tests were omitted). Patch will _not_ be necissary in next release > 2.0.0.

_This commit depends on pull request 14445_ https://github.com/NixOS/nixpkgs/pull/14445 I will update when this pull request has been accepted

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14446
base-commit: 84f3cd3e9bf90720c9d7067ae4f00ba61e4678ad
