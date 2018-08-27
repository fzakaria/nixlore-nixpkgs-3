From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-bridge: init at 2017-03-28
Date: Mon, 27 Aug 2018 11:58:28 +0000
Message-ID: <28738.c416203235@nixpkgs.nixlore.dev>
In-Reply-To: <28738@nixpkgs.nixlore.dev>
References: <28738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28738#issuecomment-416203235
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to use symlinkJoin for that

Care to elaborate? Weechat stores all of its data (except plugins since #25274) in `~/.weechat` which is writable and can't be a store path.
If you reference to my (admittedly hacky) module, I didn't do this to keep the directories writable. When I add a simple script to test it, I don't want to have a readonly store path, but a writable directory with linked scripts (at least for now).

> Any reason you haven't upstreamed those changes yet?

When I started working on this, it was just some crazy late-night experiment that was far too opinionated. It became a bit more usable for normal people, but I'm still not sufficiently confident to submit it to `nixpkgs` upstream, since I still dislike the manual configuration of files like `irc.conf` or `weechat.conf`. Many scripts store their defaults in such files, having them read-only makes the setup significantly harder.

Furthermore I'm not sure if this is the way to go. In fact, there's #33523 which also uses `screen` to allow `weechat` running on a different machine and access it via `ssh`.
It allows to configure using `/cmd foobar` through Nix (didn't know how to implement this some months ago :sweat_smile: ), however this is the better solution IMHO.
Regarding the scripts I'd prefer to implement a better resolution approach upstream which allows multiple directories to search for scripts, then we may have an even better approach for a declarative weechat configuration.

Until then I'd use my weechat module, but I'd much rather reserve some time in the next months to implement it right for upstream :)
