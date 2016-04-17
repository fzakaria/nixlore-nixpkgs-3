From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Qmake build hooks
Date: Sun, 17 Apr 2016 00:17:24 +0000
Message-ID: <14770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14770
X-GitHub-Login: abbradar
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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This adds two hooks in spirit of `autoreconfHook`: `qmake4Hook` and `qt5{4,5}.qmakeHook`. Both are meant to automatically execute `qmake` on configure stage with necessary preparations and `PREFIX` argument. I've went through all packages that use Qt and half-automatically moved them to using those hooks. Also I did a little change in Qt 5 hook, moving final qmake setup to `postHook` from `preConfigureHook` -- this allows one to override `configurePhase` is he really wants to without additional headache.

cc @vcunat @ttuegel @aszlig (I've reverted your commits that add `preConfigure` in packages -- should perhaps have announced my to-be work earlier to avoid this).

WIP because this needs testing, although it builds several Qt 4/5 packages successfully. The problem is that I cannot test all of them right now -- several are broken, and `nox-review` doesn't work because of that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14770
base-commit: 1636d1805075ab50191b78a7c533d6a4e14790b8
