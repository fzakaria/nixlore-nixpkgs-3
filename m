From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: 3.1.1 -> 3.2.0
Date: Wed, 01 Apr 2020 17:03:47 +0000
Message-ID: <82166.r385780212@nixpkgs.nixlore.dev>
In-Reply-To: <82166@nixpkgs.nixlore.dev>
References: <82166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82166#pullrequestreview-385780212
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still getting failures
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/mhfi91xvxccgwmv792a12xh9nkfk3dd7-python3.8-salmon-mail-3.2.0.drv' failed with exit code 1; last 10 log lines:
    File "/build/salmon-mail-3.2.0/salmon/routing.py", line 503, in routing_wrapper
      next_state = func(message, *args, **kw)
  TypeError: END() got an unexpected keyword argument 'anything'

  ----------------------------------------------------------------------
  Ran 147 tests in 1.510s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=147 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=147 errors=1 failures=0>
builder for '/nix/store/kd08nimwdzb8kk7nm7h160d8f35cs4bi-python3.7-salmon-mail-3.2.0.drv' failed with exit code 1; last 10 log lines:
    File "/build/salmon-mail-3.2.0/salmon/routing.py", line 503, in routing_wrapper
      next_state = func(message, *args, **kw)
  TypeError: END() got an unexpected keyword argument 'anything'

  ----------------------------------------------------------------------
  Ran 147 tests in 1.729s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=147 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=147 errors=1 failures=0>
cannot build derivation '/nix/store/aacgrwnl5b8pw7fsm271w6iwq6b3aw4m-env.drv': 2 dependencies couldn't be built
```
can you check to see if you have anything in your overlay
