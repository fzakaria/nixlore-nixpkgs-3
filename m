From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs freezes when loading tramp package
Date: Tue, 22 Mar 2016 05:21:32 +0000
Message-ID: <14113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14113
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
  - `Linux nixos 4.4.5 #1-NixOS SMP Wed Mar 9 23:35:58 UTC 2016 x86_64 GNU/Linux`
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  - NixOS
- Nix version: (run `nix-env --version`)
  - `nix-env (Nix) 1.11.2`
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  - `"16.09pre78848.9549257"`
## Describe your issue here

Emacs freezes when loading `tramp`.  I can't press any keys except `C-g` which quits the loading and there is still no `tramp` available.  Other packages that also depend on `tramp` therefore lead to a frozen emacs on startup and it won't be loaded.
### Expected result

Emacs loads the `tramp` package
### Actual result

Emacs freezes completely`
### Steps to reproduce

I am using `-Q` to tell emacs that it should not use any of my user config.
```
$ emacs -Q
M-x eval-expression
(require 'tramp)
```
 or one-liner:
```
emacs -Q --eval "(require 'tramp)" 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14113
