From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] sage: 8.9 -> 9.0, switch to python3
Date: Tue, 20 Oct 2020 17:10:49 +0000
Message-ID: <70474.c713010736@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-713010736
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once you have a working base, most of the maintenance work is
1. keeping an eye on test failures,
2. noticing them early and using `git-bisect` to detect their source
3. look for upstream tickets on trac.sagemath.org, open one if none exists.

Often the issue is either trivial or somebody has already fixed it and you just need to apply a fix. The [sage-packaging](https://groups.google.com/forum/#!forum/sage-packaging) mailing list can be helpful. Bonus points for following [sage-release](https://groups.google.com/forum/#!forum/sage-release) and/or [sage-devel](https://groups.google.com/forum/#!forum/sage-devel), but those are much higher volume.

Most of the time its just some small update breaking compatibility in a minor way. Sometimes the tests just need adjustment.

If somebody was willing to do at least (1) and (2) (pinging me with "sage test xyz was broken by nixpkgs commit asdf"), that would be a huge help. At that point we could find a solution together. Bisecting sage does take a bit of compute (depending on your resources, something in the order of one or two hours to build sagelib and run the test suite; much faster if you just run an individual test).
