From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchman: new package
Date: Mon, 07 Jul 2014 05:09:17 +0000
Message-ID: <3190.c48141392@nixpkgs.nixlore.dev>
In-Reply-To: <3190@nixpkgs.nixlore.dev>
References: <3190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3190#issuecomment-48141392
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @wmertens

> Users (real users or a NixOS module) would most likely use $WATCHMAN_CONFIG_FILE instead of rebuilding the package anyway.

Good call. If they really wanted to ensure a default they could use `makeWrapper. I'll submit a new PR shortly.

> @cstrahan, what do you say?

From a quick glance at `systemd.path`, I would say that the difference is that `watchman` is intended for interactive use by an end user. For example, Facebook uses `watchman` as part of their [`hgwatchman`](http://mercurial.selenic.com/wiki/HgwatchmanExtension) mercurial extension for fast status querying (see ["Scaling Mercurial at Facebook"](https://code.facebook.com/posts/218678814984400/scaling-mercurial-at-facebook/) for further details).

[Command-T](https://github.com/wincent/Command-T), the fast fuzzy file finder, uses `watchman` as a faster `find` - instead of scanning a directory each time the user wants to find a file (or naively caching prior scans), it queries `watchman` for just the delta since the last time it scanned the directory. This is pretty fast because it uses a compact binary format over a unix domain socket.

So it's essentially a cross-platform, does-one-thing-well unix utility that provides a fast and robust service for file change notification.

If you're curious, I intend to make use of `watchman` to implement a faster version of [`fzf`](https://github.com/junegunn/fzf) (which is essentially Command-T for bash/zshell).
