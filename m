From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: ensure that all scripts in nodejs have proper shebangs
Date: Mon, 08 Aug 2016 14:19:40 +0000
Message-ID: <17594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17594
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently npm on node 6.x is broken since npm script shebangs are not patched. I've added this in `postInstall` phase for all nodejs version so we - in the future - don't forget this.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---

This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/17594)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17594
base-commit: ca5b3368ca8156e13e5395098b7610d65aedb713
