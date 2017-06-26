From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Mon, 26 Jun 2017 17:39:38 +0000
Message-ID: <19785.c311129741@nixpkgs.nixlore.dev>
In-Reply-To: <19785@nixpkgs.nixlore.dev>
References: <19785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-311129741
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why ? What makes you expect this ?

It's not acceptable for reasonable usage to be broken out of the box.

> NixOS uses env vars to pass the terminfo database location. These variables are sourced by the shell. These variables are therefore not in the shell environment when it starts. To get this working, you need special handling in the shell, which is not perfect yet.

Why not set `TERMINFO_DIRS` in the environment in which an interactive shell is started, like we do for any other program that has some unusual environment requirements?

> I can already tell that a symlink is the simplest way to go.

It's a fine workaround, but a workaround is not a fix.
