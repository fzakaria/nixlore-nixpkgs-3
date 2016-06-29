From: "reckbo" <reckbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.numpy: f2py script missing
Date: Wed, 29 Jun 2016 23:34:28 +0000
Message-ID: <14692.c229520368@nixpkgs.nixlore.dev>
In-Reply-To: <14692@nixpkgs.nixlore.dev>
References: <14692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14692#issuecomment-229520368
X-GitHub-Login: reckbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error (pasted below)  just when trying to install  numpy for the first time via nox.  However it installed fine after running

```
nix-env -i python2.7-numpy-1.11.0

installing ‘python2.7-numpy-1.11.0’
building path(s) ‘/nix/store/f610ak803yl0hr37j4qp1jih8l9svj6q-user-environment’
created 1193 symlinks in user environment
```

I'd like to be able to install without test errors though, so I can distribute an app that needs numpy
to users.

Ryan

---

test_matlib.test_repmat ... ok
test_numpy_version.test_valid_numpy_version ... ok
test_scripts.test_f2py ... FAIL

# 

## FAIL: test_scripts.test_f2py

Traceback (most recent call last):
  File "/nix/store/frs7yp6ggv972r8784zyvxlf2nwbf9fx-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/case.py", line 197, in runTest
    self.test(_self.arg)
  File "/nix/store/n0xkqwagcq3fvivsain0db15nbpya9g2-python2.7-numpy-1.11.0/lib/python2.7/site-packages/numpy/testing/decorators.py", line 147, in skipper_func
    return f(_args, **kwargs)
  File "/nix/store/n0xkqwagcq3fvivsain0db15nbpya9g2-python2.7-numpy-1.11.0/lib/python2.7/site-packages/numpy/tests/test_scripts.py", line 99, in test_f2py
    assert_(success, msg)
  File "/nix/store/n0xkqwagcq3fvivsain0db15nbpya9g2-python2.7-numpy-1.11.0/lib/python2.7/site-packages/numpy/testing/utils.py", line 71, in assert_
    raise AssertionError(smsg)
AssertionError: Warning: neither f2py nor f2py2 nor f2py2.7 found in path

---
