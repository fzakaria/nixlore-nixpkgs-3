From: "celldee" <celldee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sway: 0.12.2 -> 0.13.0
Date: Mon, 10 Jul 2017 21:22:21 +0000
Message-ID: <27291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27291
X-GitHub-Login: celldee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1. Upgrade to version 0.13.
2. Allow swaylock lock screen utility to be built by adding build inputs pam and gdk_pixbuf. This was not getting built by the previous package derivation.
3. Allow swaybg to work correctly by including gdk_pixbuf. Background setting did not work for me using the previous package.
4. Add version number via cmake flag so that sway -v displays the version number instead of a date and branch.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27291
base-commit: 46dc5394cd995f0b5ba6c842424d1de594fead31
