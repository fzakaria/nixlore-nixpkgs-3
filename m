From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crystal: fix build in chroot environment, again
Date: Wed, 28 Dec 2016 06:12:00 +0000
Message-ID: <21453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21453
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After last pr (#21428) being merged into master, hydra still failed to build crystal,
then I realized that forgot to patch another script used by Makefile.
(I test last pr with nix.useSandbox = true, it succeed to build locally, strange..)

This time I'm sure it can be build without /usr/bin/env,
but to make sure everything works after this pr,
@mimadrid I would be very appreciated if you can also test this pr to ensure everything works with nix.useSandbox = true, and to avoid I made any silly mistake again, thank you!

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21453
base-commit: 7ae2d221cd13fd13c477387fb93aa5fb33f6bafa
