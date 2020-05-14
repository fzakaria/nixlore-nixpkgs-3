From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testing{-python}.nix: Remove log pretty-printing cruft
Date: Thu, 14 May 2020 08:26:28 +0000
Message-ID: <87191.c628478379@nixpkgs.nixlore.dev>
In-Reply-To: <87191@nixpkgs.nixlore.dev>
References: <87191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87191#issuecomment-628478379
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also baffled by this, and would appreciate some reaction from @edolstra.

For now, we kept "feature compatibility" with the perl driver, and originally planned to do all the refactoring and yakshaving after all the remaining perl test driver occurences have been removed.

As written in https://github.com/NixOS/nixpkgs/pull/86486#issuecomment-626163102, this PR didn't really fix the issue it was supposed to fix, and my [experiments around using the python logging framework](https://github.com/flokli/nixpkgs/commit/wip-test-driver-logging) revealed the test driver got a lot less powerful (no more "log nesting" for subtests, as there's no mutable log object, screenshots without any context in test output).

I'd personally suggest to make the writes to stderr threadsafe, and revert the nested log output removal (and the "no more log in `$out`) until we have some time to properly refactor this - during initial discussions about the refactor, a lot of people actually wanted to keep these log reports - we could make them a flag for hydra, if storing the jquery javascript for every test run is really a problem.
