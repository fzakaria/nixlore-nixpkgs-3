From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.grammatical-parsers: unmark broken
Date: Sun, 20 Oct 2019 12:09:02 +0000
Message-ID: <71383.c544246439@nixpkgs.nixlore.dev>
In-Reply-To: <71383@nixpkgs.nixlore.dev>
References: <71383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71383#issuecomment-544246439
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QuickCheck supports timeouts for its tests: http://hackage.haskell.org/package/QuickCheck-2.13.2/docs/Test-QuickCheck.html#v:within. I guess these are necessary for properties that rely on [`suchThat` et al](http://hackage.haskell.org/package/QuickCheck-2.13.2/docs/Test-QuickCheck.html#v:suchThat) where QuickCheck doesn't know how to construct a valid test input. Instead, the library constructs random test inputs and checks whether they satisfy a given predicate. I guess that might take a long time if "valid" inputs are sufficiently rare and sufficiently expensive to construct.

At the same time, it's feels silly to hard-code magic timeout values into your test suite, because what constitutes a reasonable timeout depends entirely on the environment that runs the tests, so how is the developer supposed to know that? If anything, that should be a command-line argument to the test suite.
