From: "judah" <judah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Fri, 21 Jul 2017 04:06:30 +0000
Message-ID: <15995.c316897049@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-316897049
X-GitHub-Login: judah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few bits of background, since it sounds like there's some misunderstanding in this thread:

- The C library that provides terminfo-related functionality has different names on different operating systems (and/or versions of a given OS), including: `ncurses`, `curses`, `ncursesw` or `tinfo`.
- The Haskell terminfo package solves this ambiguity by using a `configure` script which checks whether any of those libraries are available, and writes whichever one it finds to a buildinfo file.  More information [here.](https://www.haskell.org/cabal/users-guide/developing-packages.html#system-dependent-parameters)
- `stack --nix` runs all its build commands (including the configure script) inside of a `nix-shell`.  So stack needs to be told somehow to provide the `ncurses` dependency to that shell.  (By the time the Haskell `terminfo` package starts configuring, it's too late the since `nix-shell` has started already.).

The standard fix, as mentioned above and in the Stack documentation, is to add an explicit `nix.packages` section in `stack.yaml`.  (If that doesn't work, unfortunately tracking down the issue is probably beyond beyond my limited understanding of Nix.)

However, it sounds like you really want something like commercialhaskell/stack#2943.  That issue suggests `stack` could keep track of a hand-curated mapping from Haskell packages to Nix dependencies.  (And as it mentions, you run into this problem with pretty much any Haskell library with a C dependency, not just the `terminfo` package.)
