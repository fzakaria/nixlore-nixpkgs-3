From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Mon, 10 Feb 2020 17:21:40 +0000
Message-ID: <79707.c584234792@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-584234792
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be stupid but how can I clear the cache of `ksycoca`? I tried things like `kbuildsycoca5 --noincremental` with no luck. I also tried with a new user but had the same issue.

`kbuildsycoca5` will rebuild the current cache, but you have to actually remove all the existing caches: `rm $HOME/.cache/ksycoca5*`. Basically, this is because every KDE program runs in its own environment, so there may be multiple caches.

However, the old caches wouldn't affect a new user, so if you are seeing the same with a new user, it must be something else.
