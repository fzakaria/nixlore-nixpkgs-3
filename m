From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with seq package for Emacs 25 pre
Date: Wed, 27 Jul 2016 13:27:16 +0000
Message-ID: <17299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17299
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Emacs 25 comes with `seq` but I think `emacsPackagesNgGen` loads another `seq` on top. When launching Emacs and trying to load `seq`, you get an error:
```
(void-variable seq)
```
### Steps to reproduce

In the following, I install Emacs with `auth-password-store` (a random Emacs package depending on `seq`).
``` shellCommands
$ nix-build --expr 'with import <nixpkgs> { }; (emacsPackagesNgGen emacs25pre).emacsWithPackages [emacsPackagesNg.melpaStablePackages.auth-password-store]'
[...]

$ ./result/bin/emacs --batch --eval "(require 'seq)"
Loading /nix/store/m70yl3z2g2kbrsjg5lpcb6zqkzfmqyyc-emacs-25.1-rc1/share/emacs/site-lisp/site-start.el (source)...
Symbol’s value as variable is void: seq

$ ./result/bin/emacs --batch --eval "(princ load-path)" 2>/dev/null | tr ' ' '\n' | grep seq
/nix/store/4ysq5vfshn481scf6z231qikaiwianqk-emacs-packages-deps/share/emacs/site-lisp/elpa/seq-1.11

$ cat ./result/bin/emacs
#! /nix/store/b4xk5zs6w92xnzg851idlh2380401id1-bash-4.3-p42/bin/bash -e
export EMACSLOADPATH=$EMACSLOADPATH${EMACSLOADPATH:+:}/nix/store/4ysq5vfshn481scf6z231qikaiwianqk-emacs-packages-deps/share/emacs/site-lisp:
exec /nix/store/m70yl3z2g2kbrsjg5lpcb6zqkzfmqyyc-emacs-25.1-rc1/bin/emacs "${extraFlagsArray[@]}" "$@"

$ gunzip --stdout /nix/store/m70yl3z2g2kbrsjg5lpcb6zqkzfmqyyc-emacs-25.1-rc1/share/emacs/25.1/lisp/emacs-lisp/seq.el.gz | head
;;; seq.el --- Sequence manipulation functions  -*- lexical-binding: t -*-

[...]
;; Version: 2.3
[...]
```
Please note that `emacsPackagesNgGen` adds version 1.11 of `seq` whereas Emacs comes with version 2.3.

/cc @ttuegel @bendlas @dezgeg @mdorman
## Technical details

System: NixOS: channels/nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17299
