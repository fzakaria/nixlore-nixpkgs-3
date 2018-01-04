From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add subdirectories of site-lisp/ to Emacs' load-path
Date: Thu, 04 Jan 2018 02:25:16 +0000
Message-ID: <33412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33412
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many Emacs packages, for instance mu4e, move their `.el`-files into a subdirectory of `$out/share/emacs/site-lisp`. Nixpkgs currently only adds all files located in `$out/share/emacs/site-lisp` to the load-path but does not add the files in its subdirectories. This currently makes mu4e from Nixpkgs unusable (by default).

We have to fix this snippet of code: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/site-start.el#L1-L5

### Steps to reproduce

E.g. `nix-env -i mu4e` will not make mu4e available within GNU Emacs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33412
