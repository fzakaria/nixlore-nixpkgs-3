From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Tue, 07 Jun 2016 22:24:48 +0000
Message-ID: <15995.c224433197@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-224433197
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how Nixpkgs could solve that problem. The `terminfo` build does not declare its dependency on `ncurses`, hence the library is not included when `terminfo` is built. This seems to be well outside of the scope of thing Nix can influence; all the decisions here are made by `stack`.
