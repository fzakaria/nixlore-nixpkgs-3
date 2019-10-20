From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.grammatical-parsers: unmark broken
Date: Sun, 20 Oct 2019 07:55:02 +0000
Message-ID: <71383.c544229659@nixpkgs.nixlore.dev>
In-Reply-To: <71383@nixpkgs.nixlore.dev>
References: <71383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71383#issuecomment-544229659
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame Thanks for updating this PR.

When running the tests on my machine, the test failure looks like the following:
```console
Running 2 test suites...
Test suite quicktests: RUNNING...
Grampa
  ...
  classes
    monoid
      left  identity:     OK
        +++ OK, passed 100 tests.
      right identity:     OK
        +++ OK, passed 100 tests.
      associativity:      OK (0.21s)
        +++ OK, passed 100 tests.
      mappend = (<>):     OK (0.16s)
        +++ OK, passed 100 tests.
      mconcat:            FAIL (2.14s)
        *** Failed! Timeout (after 95 tests):
        Use --quickcheck-replay=83506 to reproduce.
    functor
      identity:           OK
        +++ OK, passed 100 tests.
      compose:            OK
        +++ OK, passed 100 tests.
    applicative
      identity:           OK
        +++ OK, passed 100 tests.
      composition:        OK (0.02s)
        +++ OK, passed 100 tests.
      homomorphism:       OK
        +++ OK, passed 100 tests.
      interchange:        OK
        +++ OK, passed 100 tests.
      functor:            OK
        +++ OK, passed 100 tests.
    Alternative laws
      left identity:      OK
        +++ OK, passed 100 tests.
      right identity:     OK
        +++ OK, passed 100 tests.
      associativity:      OK (0.02s)
        +++ OK, passed 100 tests.
    monad laws
      left  identity:     OK
        +++ OK, passed 100 tests.
      right identity:     OK
        +++ OK, passed 100 tests.
      associativity:      OK
        +++ OK, passed 100 tests.
      pure:               OK
        +++ OK, passed 100 tests.
      ap:                 OK
        +++ OK, passed 100 tests.
    monad functor
      bind return:        OK
        +++ OK, passed 100 tests.
    monad applicative
      pure:               OK
        +++ OK, passed 100 tests.
      ap:                 OK
        +++ OK, passed 100 tests.
    MonadPlus laws
      left zero:          OK
        +++ OK, passed 100 tests.
      left identity:      OK
        +++ OK, passed 100 tests.
      right identity:     OK
        +++ OK, passed 100 tests.
      associativity:      OK (0.01s)
        +++ OK, passed 100 tests.
      left distribution:  OK (0.01s)
        +++ OK, passed 100 tests.
  ...

1 out of 56 tests failed (3.50s)
Test suite quicktests: FAIL
Test suite logged to: dist/test/grammatical-parsers-0.4.1.1-quicktests.log
Test suite doctests: RUNNING...
Test suite doctests: PASS
Test suite logged to: dist/test/grammatical-parsers-0.4.1.1-doctests.log
1 of 2 test suites (1 of 2 test cases) passed.
builder for '/nix/store/1z673v0mjl39hcrp1nnz3a1p3n4g70hj-grammatical-parsers-0.4.1.1.drv' failed with exit code 1
error: build of '/nix/store/1z673v0mjl39hcrp1nnz3a1p3n4g70hj-grammatical-parsers-0.4.1.1.drv' failed
```
Here's the line in question:
```
      mconcat:            FAIL (2.14s)
        *** Failed! Timeout (after 95 tests):
        Use --quickcheck-replay=83506 to reproduce.
```
It does appear to be a timeout, as you suggest.  My guess is that this is a timeout from QuickCheck.  You might want to try running this test with `stack test` or `cabal new-test` and seeing if the error still occurs sometimes.

If the error does still occur, please report it upstream so the author knows to bump the timeout (or scale down the size of generated test cases).

If the error doesn't still occur, then it is likely some sort of nix-related problem.  The easiest solution is probably just to disable the tests with `dontCheck`, as explained above.
