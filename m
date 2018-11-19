From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-packages-deps site-lisp does not contain subdirs.el
Date: Mon, 19 Nov 2018 07:23:30 +0000
Message-ID: <50682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50682
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Packages like `mu` put their `.el` files in a subdirectory of `site-lisp` (e.g. `site-lisp/mu4e`). However these subdirs are not put into the `load path` unless `site-lisp` contains the `subdirs.el`. However `subdirs.el` is not in the `site-lisp` of `emacs-packages-deps`.

### Steps to reproduce
```shell
nix-build -E 'with import <nixpkgs> {}; (emacsPackagesNgGen emacs).emacsWithPackages (_: [mu])'
./result/bin/emacs -q --eval="(progn (require 'mu4e) (mu4e))" # Doesn't work
# Try to fix it by copying the subdirs.el
sudo cp /nix/store/knmncg521b9gmh6ihiim9jmvjhy8bgrp-emacs-26.1/share/emacs/site-lisp/subdirs.el /nix/store/kvjqp26hssxmpam9i4abcs5yqjk4gzla-emacs-packages-deps/share/emacs/site-lisp
./result/bin/emacs -q --eval="(progn (require 'mu4e) (mu4e))" # Now it works
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.16-arch1-1-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(yaseen): `"nixpkgs-19.03pre159144.0249f7d48af, stable-18.03.133370.263f7b78d6f"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
## How to fix

Literally all that needs to be done is to copy the `site-lisp.el` from `emacs` to `emacs-with-packages-deps` when building somewhere in `pkgs/build-support/emacs/wrapper.nix` (I'm not confident I know how to do this. It would be great if someone else could do it for me :laughing:).

## Related issues, pull requests and commits

https://github.com/NixOS/nixpkgs/issues/18146 https://github.com/NixOS/nixpkgs/commit/7cfdb2b1b56f25c166feee2780d7b1b59eea8923 https://github.com/NixOS/nixpkgs/pull/31722 https://github.com/NixOS/nixpkgs/issues/33412 https://github.com/lejonet/nixpkgs/commit/dd92f9152495797a098d8fc6c39e9597a0db775c

Maybe https://github.com/NixOS/nixpkgs/issues/17466 (but I'm not sure).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50682
