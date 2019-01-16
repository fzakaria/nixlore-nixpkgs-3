From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should linking against `curses` pick up `ncurses`?
Date: Wed, 16 Jan 2019 22:15:55 +0000
Message-ID: <54112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54112
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a `nix-shell -p ncurses.dev` shell, I would like to build something which invokes `gcc` as linker, passing `-lcurses`. Using `ldd` I see that `ncurses` was not picked up.

I assume there are not many distros coming with the old curses anymore. I also wonder if other distros automatically have symlinks from `curses` to `ncurses`? I mean, if linking against `curses` should generally work, then maybe Nix's `ncurses` lib could create a symlink too?

Otherwise, if you say this is bad practice and shouldn't be standard, I can try to push a change upstream to link against `ncurses`. Thanks for guidance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54112
