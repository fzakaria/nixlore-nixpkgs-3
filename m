From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sagemath: update mirrors, fix TeX Live dependency
Date: Mon, 08 Aug 2016 03:33:07 +0000
Message-ID: <17589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17589
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Many mirrors are missing from the current list of mirrors, and many are down.

The Sage derivation has `texLive` as an input, but `texLive` is marked as broken and was superseded by `texlive.combine`. Even once the derivation does not have a broken package as an input, it is still unable to build because of a problem while building ncurses, so I mark it as broken.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17589
base-commit: b8a3174aa3c6622ea82028f32987228ebc33c6ab
