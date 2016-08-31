From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: subdirs.el isn't being loaded properly from load-path
Date: Wed, 31 Aug 2016 09:58:44 +0000
Message-ID: <18146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18146
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Emacs uses `load-path` to determine file paths from where `.el` and `.elc` files should be loaded.

We create a `subdirs.el` which when stuck into `/run/current-system/sw/share/emacs/site-lisp` should mean sub directories are added to `load-path`, however although the file is there, subdirectories are not added.

Here is one report:
https://github.com/djcb/mu/issues/663#issue-106055324
### Steps to reproduce

1) install emacs
2) install `nixos.mu`
3) in an emacs-lisp-mode buffer run: `(require 'mu4e)` which throws an error about mu4e not being found

If you manually add the mu4e directory it works:
`(add-to-list 'load-path "/run/current-system/sw/share/emacs/site-lisp/mu4e")`
## Technical details
- NixOS: 16.09.git.eb9a6d0M (Flounder)
- Nix: nix-env (Nix) 1.11.3
- nixpkgs: 16.09pre89269.8512747

cc:  @chaoflow @lovek323 @peti @the-kenny @jwiegley @DamienCassou

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18146
