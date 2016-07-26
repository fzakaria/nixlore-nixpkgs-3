From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncthing: fix system service
Date: Tue, 26 Jul 2016 10:14:15 +0000
Message-ID: <17271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17271
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Commit 267e362fbc41dffd0d978ab5c8d91668b5d7d8fc broke the `syncthing` system service. This commit reverts the way the system service is defined.

Fixes #17229
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17271
base-commit: 62d11a6961fdae096de947f4971d078159f7b218
