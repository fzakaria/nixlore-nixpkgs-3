From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Thu, 16 May 2019 15:55:26 +0000
Message-ID: <61580.c493126649@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-493126649
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice Thanks for your analysis, that is good to know.

> I think a much better use of time would be to just slim down postgresql.lib and call it a day.

That is not enough for musl support though because with the current setup where we build all of postgresql with `--with-systemd`, and then throw away everything that's not `lib`, it it fails to compile already before we can throw away anything.

So in my proposal, a `libpq` package would be built with `enableSystemd = false`.

It seems a good idea to me to give that "postgres without systemd build dependency" thing a name, and I found `libpq` the easiest solution because it solves both problems (buldability and client apps not depending on any postgresql server bits) in one go.
