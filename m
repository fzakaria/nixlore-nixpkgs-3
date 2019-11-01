From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicate AUCTeX package
Date: Fri, 01 Nov 2019 15:24:02 +0000
Message-ID: <72438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72438
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There are currently two ways to install AUCTeX 
 1. Through a individually maintained top-level derivation that specifies additional native dependencies
[pkgs/tools/typesetting/tex/auctex](https://github.com/NixOS/nixpkgs/blob/69d58ee24506e2b3b5aff347ae3b0791110340ec/pkgs/tools/typesetting/tex/auctex/default.nix)
 2. Auto-generated from elpa
https://github.com/NixOS/nixpkgs/blob/3702a4b833db1d76fa4e4e9979b6812624ef83aa/pkgs/applications/editors/emacs-modes/elpa-generated.nix#L222

As suggested in irc, the top-level expression should propably be moved to [elpa-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs-modes/elpa-packages.nix) as override.

/cc @adisbladis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72438
