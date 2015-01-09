From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added gimp development version
Date: Fri, 09 Jan 2015 20:07:51 +0000
Message-ID: <5647.c69391112@nixpkgs.nixlore.dev>
In-Reply-To: <5647@nixpkgs.nixlore.dev>
References: <5647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5647#issuecomment-69391112
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So where would be the right place to drop such packages?

Anywhere but (upstream) nixpkgs? ;-)

> I'd be glad if there were a place where I can find development packages. If s.o. already wrote an
> expression I don't unnecessarily have to loose time to write my own one.

Some thoughts come to mind:
- Did you try using `overrideDerivation`? I think it works well, very few lines needed to provide your own (exact) version of a package, given that the build system interface is mostly the same. There is usually no need to copy expressions, and you get to update exactly when you want (no need to create pull request, wait for channel updates...).
- What's the ultimate goal for development packages in nixpkgs? IMHO, nixpkgs is about packaging latest (stable) releases of all open source software. This is a big job. Also tracking git HEAD of "the world", in parallel, is just crazy (IMHO). (I know you just proposed to package _one_ package, which is not crazy, but it's the principle.)

> Can we just keep them in a separate branch?

Slightly better, but I still think few people will use this and it will have a high chance of getting outdated quickly (people loose interest and don't clean up).

You could also make a fork of nixpkgs which contains only unreleased/development packages.

Or help gimp upstream to make releases that can be used in distros.
