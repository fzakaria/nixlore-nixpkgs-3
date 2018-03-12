From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua 5.2 does not ship "loadstring" but on debian it does
Date: Mon, 12 Mar 2018 08:07:11 +0000
Message-ID: <36816.c372223311@nixpkgs.nixlore.dev>
In-Reply-To: <36816@nixpkgs.nixlore.dev>
References: <36816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36816#issuecomment-372223311
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian builds lua5.2 with:
CFLAGS= -Wall -Wextra -DLUA_COMPAT_ALL $(SYSCFLAGS) $(MYCFLAGS)
CXXFLAGS= -Wall -Wextra -DLUA_COMPAT_ALL $(SYSCFLAGS) $(MYCXXFLAGS)

Nix:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/lua-5/5.2.nix#L1

It is a option, so you should override lua package to enable compat just for this package, or use lua5.1/luajit.
