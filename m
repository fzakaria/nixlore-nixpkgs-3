From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsPackages: remove outdated helm
Date: Sun, 03 Apr 2016 07:04:00 +0000
Message-ID: <14420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14420
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true -A emacsPackagesNg.helm`)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of some pkgs that depend on this change using `emacsWithPackages (epkgs: [ epkgs.helm epkgs.helm-projectile ])`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

`helm-20150105` was added in https://github.com/NixOS/nixpkgs/pull/6250, which looks like an abandoned path since we now have automatically generated melpa packages.

Meanwhile, `helm-projectile` (probably among other packages) requires a newer `helm` (one that has `helm-types.el` i.e. 1.7.7 onwards). `helm-1.9.2` is already in `melpa-stable-generated.nix`. This removal makes that work (and hopefully others).

Question: is there any plan for `emacs-packages.nix`? IIUC it's just there for overrides (e.g. when some auto generated melpa packages are broken). If there are melpa generated packages that aren't broken, they should be removed from `emacs-packages.nix`, is that correct?

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14420
base-commit: bcc8e0ca1e48747cc54cc7c50fbd50bb341d2f89
