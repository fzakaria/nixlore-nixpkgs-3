From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] distcc: add libiberty as a buildInput
Date: Mon, 28 Mar 2016 06:10:42 +0000
Message-ID: <14259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14259
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes https://hydra.nixos.org/build/33700817

cc @simons

This is intended to fix the build failure. However, I'm not sure how to test - on my system (x86_64 NixOS) the build succeeds both with and without this diff (libiberty headers are already found due to this line `export CPATH=$(ls -d ${gcc.cc}/lib/gcc/*/${gcc.cc.version}/plugin/include)`). Apparently this doesn't work on i686, so hopefully depending on libiberty will.

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14259
base-commit: 04cfea8f8f3562a98059954a6ed404020fb74b6f
