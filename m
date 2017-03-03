From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gVim does not recognise dead keys (for accents and diacritics)
Date: Fri, 03 Mar 2017 12:53:15 +0000
Message-ID: <23442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23442
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have gVim 7.4.2367 on NixOS, and it does not recognise [dead keys](https://en.wikipedia.org/wiki/Dead_key), so i cannot use some accents in my usual keyboard layout (Canadian French multilingual).

I think my `gvim` comes from `nixos.vimHugeX`  (`vim_configurable-7.4.2367`). I did not install it either imperatively or declaratively (i did first, but then removed).  It must be a dependency of something, i suppose, maybe of GNOME 3.  (*Update*: no, it was not a dependency, see the [comments](https://github.com/NixOS/nixpkgs/issues/23442#issuecomment-283979624) below.)

Dead keys work in terminal version of my Vim, as well as in other applications.

I've found one reference to this issue [in \#nixos IRC log](https://botbot.me/freenode/nixos/2016-06-12/?msg=67733881) from June 2016.

### Steps to reproduce

Start `gvim` from terminal, select Canadian French Multilingual as the input source and hit twice the dead `^` (the same key as `[` in the US layout).  This should print a single `^`, but it prints nothing.  Alternatively, hit the dead `^` and then `a`.  This should print `â`, but it prints `a`.

## Technical details

* NixOS: `16.09.1803.40de598 (Flounder)`.
* Nix version: `1.11.6`.
* Nixpkgs version: `16.09.1803.40de598`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23442
