From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Wed, 07 Aug 2019 05:36:12 +0000
Message-ID: <66187.c518947469@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-518947469
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WilliButz xautolock runs fine after [installing xlockmore](https://gitlab.com/victor-engmark/root/commit/fbad04d8cf6cd0ba8d6585d7c1a62313eecdc393); the only error in `systemctl --user status xautolock.service` is

> xlock: can not find font: \*8x16\*, using fixed...

which I don't know how to fix yet (I've installed `terminus_font` which claims to support 8x16, but it's not used for some reason).

That error is of course also in `journalctl --user -eu xautolock.service`, and there's also a few

> xautolock is already running (PID [number]).

entries which I don't know the source of.

I'm not sure why you're asking about these though; the problem AFAICT is simply that enabling xautolock is in itself not enough to have a functioning locker. I need to somehow realize that

1. I need to install a locker (not easy to derive from just the fact that the screen goes black after 15 minutes but doesn't lock) and
1. if that locker is not xlockmore I will need to configure it (also not easy to derive unless you read the Nix module).

I expect for many users (or 100% of non-programmers) the distinction between an "idle detector" like xautolock (which even has "lock" in the name) and a "locker" like xlockmore is about as academic as the difference between a desktop manager and a window manager, and that it would be helpful (as in, not necessarily theoretically or academically correct, but something which could possibly help adoption) to install the missing link when enabling xautolock but not specifying a custom locker command.

Would it for example be possible for the resolution of `${pkgs.xlockmore}` to fail if xlockmore is not installed? Is there a way to express this sort of relationship in an expression, to get a useful error message if the locker command does not exist because the required package is not installed?
