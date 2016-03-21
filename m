From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] Gem with config
Date: Mon, 21 Mar 2016 00:06:14 +0000
Message-ID: <14096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14096
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The goal of this PR was to move the application of the gemConfig inside of buildRubyGem so we can also benefit from those patches if buildRubyGem is used directly.

The implementation is not entirely satisfying and I'm looking for feedback if it's possible to make it any shorter.

The last commit is a different project and is WIP but I used it to test my changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14096
base-commit: e45c1aad669f1aa1556f947a87dc9b5b7109243e
