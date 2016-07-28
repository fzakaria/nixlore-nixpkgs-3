From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alliance: 5.0 -> 5.1.1
Date: Thu, 28 Jul 2016 22:37:24 +0000
Message-ID: <17353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17353
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@fpletz noticed it was broken in https://github.com/NixOS/nixpkgs/pull/17322 so I figured I'd fix it.

Note it's pretty much a complete package rewrite with over 7 years in-between tarballs.

The binaries require about a dozen /etc/ files I didn't feel like writing a module for. So, there's now two scripts: _alliance-install_ and _alliance-uninstall_ to handle their deployment (root required).

The documentations are copied as is into $out/share/alliance instead of being compiled with latex.

xgra (graph viewer) doesn't seem to work. Lessfit complained about deprecated X functions while motif failed silently. The other binaries execute fine.

Finally, I switched from lesstif to motif.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17353
base-commit: dfa2f8040ece526fc65c7b2865e550b50c56938d
