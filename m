From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Emacs package updates
Date: Sat, 16 Jan 2016 19:34:23 +0000
Message-ID: <12410.c172248670@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410#issuecomment-172248670
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can easily be solved by serializing the intermediate structures in emacs2nix (I highly recommend `safecopy` and/or `acid-state` packages here since they can implement all of that with a couple of lines of code (Template Haskell FTW!) ++ a hopefully trivial merge function).

As soon as I cache the intermediate data, the person with the cache (me) is the only person who can safely generate the package set. That's not an immediate problem, but it will become one the first time someone wants a package updated Right Now for an important fix, and I'm not around.

> I can be wrong of course, but I suspect that your test measures something different from what you think it does. May I get the "one-big-file" branch somewhere so that I could profile both with `perf`?

Sure! It is [here](https://github.com/ttuegel/nixpkgs/tree/emacs-packages-one-file). I only put the `melpaPackages` expressions into a single file so far, but that is by far the largest set, so it should be a good benchmark.
