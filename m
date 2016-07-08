From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pidgin-osd: init at 0.1.0
Date: Fri, 08 Jul 2016 01:47:30 +0000
Message-ID: <16792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16792
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a straightforward pidgin plugin; not sure how popular it is, but it's cheap to add.  I hand-rolled this plugin on Gentoo; might as well do it properly on Nix.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS) - **I believe I did this correctly**; I set this (well, nix.useSandbox) in /etc/nixos/configuration.nix, ran nixos-rebuild switch, and then compiled it.
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` - **No dependencies** on this new package
- [x] Tested execution of all binary files (usually in `./result/bin/`) - **more or less** - I built a pidgin-with-plugins using it, and it works for me.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).  **To the best of my ability** without spending too long agonizing.

---

A straightforward pidgin plugin; kind of ancient, but still works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16792
base-commit: a54eb3a49acc8c24ff1f31dd74964984aebb96fc
