From: "asvyazin" <asvyazin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Fri, 21 Jul 2017 09:00:51 +0000
Message-ID: <15995.c316946817@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-316946817
X-GitHub-Login: asvyazin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something indeed happened (recently?) and now explicit adding `ncurses` in `nix.packages` doesn't work for terminfo anymore.

Also interesting that if you manually unpack terminfo-0.4.1.0 (with `stack unpack terminfo`) and run `nix-shell -p gcc -p ncurses` in terminfo-0.4.1.0 directory and then run `./configure` script in this nix-shell then the script succeeds. But `stack build` doesn't work even in this working nix-shell.
