From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Behavior of broken Sage package is confusing.
Date: Thu, 14 Feb 2019 19:30:40 +0000
Message-ID: <55648.c463760135@nixpkgs.nixlore.dev>
In-Reply-To: <55648@nixpkgs.nixlore.dev>
References: <55648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55648#issuecomment-463760135
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We shouldn't be forcing everyone to run tests that last this long

We're not forcing anyone to do that any more than we're forcing anyone to build chromium. The tests are normally run by hydra.

> I would say that about 15 minutes should be the upper bound for a test.

That just isn't enough for sage.

> It's also a little weird to put the tests in a separate derivation.

Its a little similar to @Profpatsch's "with tests". Its done because the build and the test both take significant time and its not always necessary to rebuild sage when rerunning the tests (for example when adjusting the runtime env). Also makes it possible to disable the tests while still using substitution or to just run a single test (mostly for `git-bisect`).

Its a bit ad-hoc here, but I think this is the way to go for install tests.
