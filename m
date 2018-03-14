From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 14 Mar 2018 13:35:24 +0000
Message-ID: <30429.c373022460@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-373022460
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to check  if I could reenable the tests  from a nix-shell with `export out=toto` but these 2 simple tests still fail https://github.com/pazz/alot/blob/master/tests/helper_test.py#L442
```
test_simple_address_with_real_name (tests.completion_test.AbooksCompleterTest) ... ok
test_dont_choke_on_special_regex_characters (tests.completion_test.StringlistCompleterTest) ... ok

======================================================================
ERROR: test_env_doesnt_pollute (tests.helper_test.TestCallCmdAsync)
test_env_doesnt_pollute
----------------------------------------------------------------------
ProcessTerminated: A process has ended with a probable error condition: process ended with exit code 1.

======================================================================
ERROR: test_env_set (tests.helper_test.TestCallCmdAsync)
test_env_set
----------------------------------------------------------------------
ProcessTerminated: A process has ended with a probable error condition: process ended with exit code 1.

----------------------------------------------------------------------
Ran 340 tests in 6.602s

FAILED (errors=2, expected failures=2)
Test failed: <unittest.runner.TextTestResult run=340 errors=2 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=340 errors=2 failures=0>

nix-shell -A python27Packages.alot ~/nixpkgs  10,03s user 1,82s system 43% cpu 27,462 total
```
