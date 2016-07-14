From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webkitgtk24x: 2.4.9 -> 2.4.11
Date: Thu, 14 Jul 2016 22:01:08 +0000
Message-ID: <16970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16970
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Html preview in gnucash26 was broken. I updated the package and added a new configureFlag
to disable JIT (similar to how debian packages webkitgtk). It seems like html preview now works properly in gnucash26!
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

Some further testing might be needed to nail down whether disabling jit is really necessary, but I don't really have the resources to recompile webkit everytime.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16970
base-commit: c30d4e07c5e4c0e39da1da56aa7ddfaa59674691
