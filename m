From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cvxpy
Date: Tue, 08 Oct 2019 20:32:10 +0000
Message-ID: <59518.c539691549@nixpkgs.nixlore.dev>
In-Reply-To: <59518@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518#issuecomment-539691549
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, this PR can fail at test time, possibly due to bad seeds:

```
======================================================================
FAIL: test_ch8_mcsdp (test_examples.TestExamples)
----------------------------------------------------------------------
Traceback (most recent call last):                     
  File "/build/cvxopt-1.2.3/tests/test_examples.py", line 48, in test_ch8_mcsdp
    self.assertAlmostEqualLists(list(z[::n+1]),n*[1.0],5)
  File "/build/cvxopt-1.2.3/tests/test_examples.py", line 19, in assertAlmostEqualLists
    for u,v in zip(L1,L2): self.assertAlmostEqual(u,v,places)
AssertionError: 3.1962078445048556 != 1.0 within 5 places
----------------------------------------------------------------------
Ran 39 tests in 172.236s
FAILED (failures=1, skipped=6)
```

This is the second time I've run this build. The first time the value was ~1.2

Given the nature of the test, it is probably a bug in the software ~and it might be worth bumping this to the latest 1.0.25~. This is not fixed in 1.0.25 and I'm not sure where this bug is coming from : (
