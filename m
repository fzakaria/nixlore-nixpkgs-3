From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unibilium can't find ncurses terminfo dir
Date: Sat, 12 May 2018 14:58:38 +0000
Message-ID: <40404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40404
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am investigating terminfo related problems (my neovim leaks ANSI code everywhere even though terminfo is loaded and looks correct), The fault might lie in unibilium I am not sure (might not pick up TERMINFO_DIRS correctly at buildtime/runtime ?).

while doing so I wanted to run https://github.com/mauke/unibilium/blob/e3b16d6219ca1cb92d98b1d9cc416b49a3ac468e/Makefile#L36 but the program does 
ncursesw6-config --terminfo-dirs which returns the ncurses embedded terminfo instead of the system ones.

Ncurses has these flags:
```
  --with-terminfo-dirs=XXX specify list of terminfo directories (default: DATADIR/terminfo)
  --with-default-terminfo-dir=DIR default terminfo directory (default: DATADIR/terminfo)
```
I wonder if these should point to /etc/terminfo instead (my current $TERMINFO_DIRS is `/home/teto/.nix-profile/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo:/etc/profiles/per-user/teto/share/terminfo`)    ? or prepend it at least ? 
Right now programs rely on the environment variable TERMINFO_DIRS, such a modification could make terminfo discovery more reliable.

@wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40404
