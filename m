From: "mboisson" <mboisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncurses recursive symlink
Date: Wed, 31 Jan 2018 22:05:35 +0000
Message-ID: <34472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34472
X-GitHub-Login: mboisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The ncurses recipe creates symlinks to the parent directory for "include/ncurses" and "include/ncursesw". This is to ensure that one can include header files using `ncurses/<header>`, `ncursesw/<header>` or just `<header>`. The problem is that when you try to install both ncurses5 and ncurses, using nixos 16.09, these symlinks send `nix-env --preserve-installed -i` into an infinite loop. This seems to be fixed in 17.09, but we run 16.09.

In our fork of nixpkgs, I have this commit:
https://github.com/ComputeCanada/nixpkgs/commit/040fa5b27c2f1b0222693ae36b92e87efa377063

This replaces the symlink of the directory by symlinks of each header file. This is the strategy used on CentOS and Fedora, and it prevents the problem I ran into.

My question: Do people care and should I open a PR upstream for this commit (and if so against which branch, 16.09 ? 17.09 ? other ?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34472
