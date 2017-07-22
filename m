From: "asvyazin" <asvyazin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Sat, 22 Jul 2017 05:17:42 +0000
Message-ID: <15995.c317156442@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-317156442
X-GitHub-Login: asvyazin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case `stack build` can't find `ghc` without `--nix` flag (or `nix.enable: true` in stack.yaml) and with this flag it fails at configure step `configure: error: curses library not found, so this package cannot be built`. 
But if I run `nix-shell -p gcc -p ncurses -p ghc` and then `stack build --system-ghc` (without `nix.enable: true` in stack.yaml of course) then it indeed works.
