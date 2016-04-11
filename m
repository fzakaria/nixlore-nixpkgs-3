From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mygui: add withOgre argument
Date: Mon, 11 Apr 2016 12:55:15 +0000
Message-ID: <14593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14593
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [n/a] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Added a withOgre argument according to #14587 so it doesn't depend on Ogre (and indirectly on nvidia-cg-toolkit, which is nonfree)

Compiling openmw with {withOgre = false} worked (it didn't recompile, just repeated the result from the previous commit which used overrideDerivation). Building with withOgre = true (the default) wasn't done yet, but this one is supposed to be exactly the same as before.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14593
base-commit: 5e5ef22d7367b3aa453504e8819985ec2ccda8fe
