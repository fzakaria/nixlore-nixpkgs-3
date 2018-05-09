From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Wed, 09 May 2018 21:25:53 +0000
Message-ID: <33219.c387880484@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-387880484
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you explain a bit further about what you mean by "the problem with such a fix would be that non-interactive non-login uses of zsh (like non-interactive ssh, cron, at, etc) would break"?

Login shell is not just the first (parent) shell of a session. A shell needs to be invoked in a special way (see the man) to become a login shell. I doubt you ever run any login shells. For instance, tty emulators don't run login shells.

From `man zshall` (bash is similar):

> STARTUP/SHUTDOWN FILES
> 
> Commands  are  first read from /etc/zshenv; this cannot be overridden. ...
>
> Commands are then read from $ZDOTDIR/.zshenv.  If the shell is a login shell, commands are read from /etc/zprofile and then $ZDOTDIR/.zprofile.  Then, if  the shell  is  interactive,  commands are read from /etc/zshrc and then $ZDOTDIR/.zshrc.  Finally, if the shell is a login shell, /etc/zlogin and $ZDOTDIR/.zlogin are read.

Most things don't run login shells, which means that most uses of zsh will get an almost empty env (not populated by set-environment).

`/etc/zshenv` bears such a name because you are _supposed to set environment there_.
