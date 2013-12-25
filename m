From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ncurses: install *.pc files (pkg-config)
Date: Wed, 25 Dec 2013 12:27:54 +0000
Message-ID: <1408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1408
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make e.g. "pkg-config --cflags ncursesw" work.

We also have ncurses v5.4 (old) in nixpkgs, but that version doesn't
know how to generate *.pc files. So I'm not touching it.

There is one thing I'd like to discuss before this is merged. In the ncurses expression there is this comment[1]:

  # When building a wide-character (Unicode) build, create backward
  # compatibility links from the the "normal" libraries to the
  # wide-character libraries (e.g. libncurses.so to libncursesw.so).

Should that also apply to the pkg-config files? With this patch pkg-config will know about "ncursesw", but should we also make it know about "ncurses" (minus the 'w')? (Of course, if ncurses is built _without_ unicode/wide chars then it'll probably generate "ncurses" *.pc files and not "ncursesw".)

My initial thought is "no". I don't know why we want to make "backward compatibility links" in the first place. Is it completely safe?

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/ncurses/default.nix#L36-38

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1408
base-commit: 95f443fda46758ca11c7a63646d07a51fafc030c
