From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Fri, 06 Jul 2018 17:08:59 +0000
Message-ID: <42918.c403093486@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-403093486
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that doesn't actually fix the problem...

Edit: The test error is very enlightening

```
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-cvxopt-1.2.0.drv-0/cvxopt-1.2.0/tests/test_modeling.py", line 57, in test_case3
    self.assertTrue(lp3.status == 'optimal')
AssertionError: False is not true
```
