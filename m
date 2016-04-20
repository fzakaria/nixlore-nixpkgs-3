From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oraclejdk: 8u77 -> 8u91, 8u92
Date: Wed, 20 Apr 2016 12:55:49 +0000
Message-ID: <14851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14851
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

8u91 is Critical Patch Update (CPU), contains security vulnerability fixes.
8u92 is Patch Set Update (PSU), contains security vulnerability fixes and other bug fixes.

8u91 release notes: http://www.oracle.com/technetwork/java/javase/8u91-relnotes-2949462.html
8u92 release notes: http://www.oracle.com/technetwork/java/javase/8u92-relnotes-2949471.html

Both tested on x86_64.

This PR also contains fix for `closure-size` disaster.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14851
base-commit: 50df762e719d9702f88dac452bf20dc6ec7ef36c
