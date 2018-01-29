From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] backport borgbackup 1.1.4 for release-17.09
Date: Mon, 29 Jan 2018 11:04:43 +0000
Message-ID: <34368.c361212050@nixpkgs.nixlore.dev>
In-Reply-To: <34368@nixpkgs.nixlore.dev>
References: <34368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34368#issuecomment-361212050
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, thanks!

Re-cherry-picked the `openblas` and the `guzzle_sphinx_theme` commits.

The borgbackup commits are a bit trickier, as the changes are a combination from multiple commits (borgbackup itself), or the referenced commit did more (remove nckx from more than borgbackup). What do you want me to do there?

Additionally, I tried building borgbackup on the aarch64 machine, but this fails at [`python3.6-cffi`](https://clbin.com/YtufH). Most likely this was already broken, but maybe someone could take a look?
