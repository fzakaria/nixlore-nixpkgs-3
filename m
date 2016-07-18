From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] liberationsansnarrow: init at 1.07.3
Date: Mon, 18 Jul 2016 21:02:03 +0000
Message-ID: <17080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17080
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Font was formerly included in NixOS as part of the Liberation Fonts, but license changes of the rest of the Liberation fonts) made this excellent font be dropped by Red Hat in the most recent versions. However, there are many documents still out there which reference this GPLv2 licensed font as it was installed by default on many Linux distro's for years - hence the packaging.

I've mirrored the way in which the Liberation fonts are included, by having two install methods: one through source and one binary.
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17080
base-commit: cb53771d93b989660888855fb31da9ecc2c5803e
