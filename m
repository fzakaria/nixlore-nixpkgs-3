From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.numpy: f2py script missing
Date: Mon, 18 Apr 2016 13:02:20 +0000
Message-ID: <14692.c211371215@nixpkgs.nixlore.dev>
In-Reply-To: <14692@nixpkgs.nixlore.dev>
References: <14692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14692#issuecomment-211371215
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test error:

```
test_scripts.test_f2py ... FAIL

======================================================================
FAIL: test_scripts.test_f2py
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/mcbrxgzcy12yd51gm8w9xwfy8gabqy9x-python3.5-nose-1.3.7/lib/python3.5/site-packages/nose/case.py", line 198, in runTest
    self.test(*self.arg)
  File "/nix/store/w7d3x53i8d099idj7v603rjgs8m7psn7-python3.5-numpy-1.11.0/lib/python3.5/site-packages/numpy/testing/decorators.py", line 147, in skipper_func
    return f(*args, **kwargs)
  File "/nix/store/w7d3x53i8d099idj7v603rjgs8m7psn7-python3.5-numpy-1.11.0/lib/python3.5/site-packages/numpy/tests/test_scripts.py", line 99, in test_f2py
    assert_(success, msg)
  File "/nix/store/w7d3x53i8d099idj7v603rjgs8m7psn7-python3.5-numpy-1.11.0/lib/python3.5/site-packages/numpy/testing/utils.py", line 71, in assert_
    raise AssertionError(smsg)
AssertionError: Warning: neither f2py nor f2py3 nor f2py3.5 found in path
```

Actually, `f2py3.5m` does work.

```
$ nix-shell -p pythonPackages.numpy --run f2py3.5m -v
2
```

But indeed, `f2py` is missing. I could add symbolic links.
