From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aucdtect: init at 0.8.2
Date: Wed, 20 Apr 2016 15:49:42 +0000
Message-ID: <14852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14852
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A binary distribution of the TA Analyzer that verifies if audio files are in fact lossless.
- Sources  are not available, but the binaries are released as "Freeware". As there are no free sources available, the user must `{ allowUnfree = true; }`.
- There is only a 32 bit version available, but it is statically linked and thus works on 64 bit.
- There is also a Windows binary available, but I have no machines to test that on, hence the `assert stdenv.isLinux;`
###### Things done
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14852
base-commit: 1636d1805075ab50191b78a7c533d6a4e14790b8
