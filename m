From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dill: enable tests
Date: Tue, 21 Jan 2020 23:50:52 +0000
Message-ID: <78215.c576941295@nixpkgs.nixlore.dev>
In-Reply-To: <78215@nixpkgs.nixlore.dev>
References: <78215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78215#issuecomment-576941295
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

honestly, looking at the test suite, the original comment is pretty accurate. The test suite doesn't:
- use a normal test runner like nose, pytest, or unittest
- ran in imperative manner
- few other things as well

I would recommend AGAINST using a test suite for this package, and would probably go so far as to say you shouldn't use this package in production because of it's odd import behavior. For example, the imports begin to create cycles:
```
ImportError while importing test module '/build/dill-0.3.1.1/tests/test_module.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/blf6jxfx5g36gp0yadm0ykr8h6fmif39-python3.7-dill-0.3.1.1/lib/python3.7/site-packages/dill/__diff.py:226: in _imp
    mod = __import__(*args, **kwds)
tests/test_module.py:11: in <module>
    import test_mixins as module
/nix/store/blf6jxfx5g36gp0yadm0ykr8h6fmif39-python3.7-dill-0.3.1.1/lib/python3.7/site-packages/dill/__diff.py:226: in _imp
    mod = __import__(*args, **kwds)
E   ModuleNotFoundError: No module named 'test_mixins'
```
