From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Sun, 21 Jan 2018 14:54:42 +0000
Message-ID: <33219.c359254136@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-359254136
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [The bug ...] is caused by setting the system session variables in `/etc/zshenv` (which is sourced by each instance) and not `/etc/zprofile` (which is only sourced by login shells). Thus I think the fix is to move ...

The problem with such a fix would be that non-interactive non-login uses of zsh (like non-interactive ssh, cron, at, etc) would break.

The crux of the problem, as I see it, is just

> When using zsh as the default shell, the XDG_DATA_DIRS environment variable is reinitialized

which comes from re-sourcing `set-environment` script because we have different `__ETC_*_SOURCED` variables when all we want to set everything exactly once.

I see three solutions here:

* fight with the order things get sourced (which most comments above suggest a variant of),
* add some more environment variables to control sourcing (and push the problem for later),
* simply fix `set-environment` script to ignore things that are already set.

Sure, the latter solution changes semantics somewhat, but, I think, its the proper way to go here.

Since `set-environment` gets generated from a centralized location and env vars there get values merged by `lib.types`
I don't think we need to introduce anything with `append-and-export` semantics.
Simply ignoring should be enough. This way would also uncover bugs in services that reset env vars they shouldn't touch (or should merge with nixos environment).

Note that Steam games have a similar problem with overriding `LD_LIBRARY_PATH` (see #33218, for instance) and I would have liked nixpkgs integration to make wrappers that fix their start scripts instead of having `NIX_LD_LIBRARY_PATH` hack of #31263.
