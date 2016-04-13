From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibus-table-with-plugins: init at 1.9.11
Date: Wed, 13 Apr 2016 23:21:46 +0000
Message-ID: <14672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14672
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is the long-promised plugin system for `ibus-table`. The idea is that `ibus-table-others`, for example, is a plugin to `ibus-table`, and the whole thing is a plugin to `ibus`. Plugins to `ibus-table` have already been compiled using a clean `ibus-table`, and all we have to do is copy the results over.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14672
base-commit: 6f3e72eef6332ae988d213c76f77db65e8897e62
