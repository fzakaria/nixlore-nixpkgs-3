From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: add headless build (without Qt dependency)
Date: Sat, 27 Aug 2016 01:27:51 +0000
Message-ID: <18026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18026
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Almost every time I tried to nixops deploy virtualbox from `-small` channel I had to recompile Qt, which lasts very long. Headless build allows to get rid of it for cases when we don't have X enabled (and saves ~300Mb of closure size)

Closes https://github.com/NixOS/nixpkgs/issues/8834 .
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [X] simple test that starts and shutdowns machine

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18026
base-commit: 58db7f508f815ac7c1e12e3abd8f7d0fcf25a0cb
