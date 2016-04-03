From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Avoid conflicts in emacs withpackages
Date: Sun, 03 Apr 2016 19:37:26 +0000
Message-ID: <14429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14429
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#12738 introduced a change that exposes all dependencies of a wrapped emacs in the general bin directory (same for the elisp dependencies in the general site-lisp directory).

I use emacsWithPackages to install an emacs in my env with all the packages I use, after that change I both get conflicts with installed packages and undesired binaries in my PATH.

This change moves the binaries and elisp files to a "private" directory to avoid exposing them too much.

Still, I preferred the previous implementation that just added the paths in the store to site-start, but I gather that is too slow for some users. Maybe a better solution would be to create a path in the store with links to all the dependencies and add that single path to site-start.
###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #<insert id>

cc @ttuegel

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14429
base-commit: a703bd49a9a528fb451b69b707c463f474d2d660
