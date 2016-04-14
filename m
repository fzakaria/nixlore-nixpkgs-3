From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] caddy: build only with go 1.6
Date: Thu, 14 Apr 2016 23:21:54 +0000
Message-ID: <14709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14709
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X (fails because of broken stdenv https://github.com/NixOS/nixpkgs/issues/14704)
  - [x] Linux (tested on debian 7)
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (nox explodes (https://github.com/madjar/nox/issues/43), but should be fine. no pkgs depend on this)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

caddys readme suggests:

> Note: You will need Go 1.6 or newer.

@angus-g @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14709
base-commit: 5c7131213e6529bced8a6426245a3ed968a19d3c
