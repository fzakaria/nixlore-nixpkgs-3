From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ls` from `coreutils` doesn't colorize orphaned symlinks, should this be changed?
Date: Wed, 27 Nov 2019 10:10:07 +0000
Message-ID: <74317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74317
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As in the title.

At the moment ls colors orphaned symbolic links just as normal symbolic links per default.

As symbolic links are really ubiquitous in nix or nixos, is it a good a idea to change that default setting?
(From reading the comments in the source, the idea is not following symbolic links, if it isn't really necessary, to avoid the work. Coloring orphaned links different per default, all the effort not to follow symbolic links, wouldn't be used usually.)

It's a one line change, I could happily provide a pr (or is it mr) for.

### Steps to reproduce

In a directory without the files `a` and `b`.

    ln -s a b
    LS_COLORS="" ls --color=always

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74317
