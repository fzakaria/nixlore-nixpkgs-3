From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-bridge: init at 2017-03-28
Date: Mon, 27 Aug 2018 12:38:02 +0000
Message-ID: <28738.c416212486@nixpkgs.nixlore.dev>
In-Reply-To: <28738@nixpkgs.nixlore.dev>
References: <28738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28738#issuecomment-416212486
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18-08-27 04:58, Maximilian Bosch wrote:
> > You might want to use symlinkJoin for that
> 
> Care to elaborate? Weechat stores all of its data (except plugins since #25274) in `~/.weechat` which is writable and can't be a store path.
> If you reference to my (admittedly hacky) module, I didn't do this to keep the directories writable. When I add a simple script to test it, I don't want to have a readonly store path, but a writable directory with linked scripts (at least for now).

Yeah I was talking about that module. I didn't read it in detail so I didn't realize that you're writing to `~/.weechat`. I thought that all scripts had to be in one location but you could at least set that location. If thats not the case I understand why you didn't upstream it.

> > Any reason you haven't upstreamed those changes yet?
> 
> When I started working on this, it was just some crazy late-night experiment that was far too opinionated. It became a bit more usable for normal people, but I'm still not sufficiently confident to submit it to `nixpkgs` upstream, since I still dislike the manual configuration of files like `irc.conf` or `weechat.conf`. Many scripts store their defaults in such files, having them read-only makes the setup significantly harder.

Makes sense. Those files should still be modifiable by the user.

> Furthermore I'm not sure if this is the way to go. In fact, there's #33523 which also uses `screen` to allow `weechat` running on a different machine and access it via `ssh`.
> It allows to configure using `/cmd foobar` through Nix (didn't know how to implement this some months ago :sweat_smile: ), however this is the better solution IMHO.
> Regarding the scripts I'd prefer to implement a better resolution approach upstream which allows multiple directories to search for scripts, then we may have an even better approach for a declarative weechat configuration.
> 
> Until then I'd use my weechat module, but I'd much rather reserve some time in the next months to implement it right for upstream :)

Great, thanks for the clarification and you work on this :)
