From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] vala_0_26: remove
Date: Sun, 25 Sep 2016 17:34:34 +0000
Message-ID: <18957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18957
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

get rid of old vala version
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

**imho it's very advisable to use all gnome packages from the same package set to ensure they are compatible and avoid depending on two different builds of the same package**

when vanubi is updated to compile with a current vala, https://github.com/NixOS/nixpkgs/commit/c82b9738fbc747d55445b369177042f21918b472 should be reverted.

@lethalman for vanubi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18957
base-commit: 9263ad3ff8236492e25453652942860c7ad88e7f
