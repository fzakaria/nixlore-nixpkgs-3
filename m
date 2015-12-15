From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python scipy: fix tests
Date: Tue, 15 Dec 2015 13:21:32 +0000
Message-ID: <11721.c164762203@nixpkgs.nixlore.dev>
In-Reply-To: <11721@nixpkgs.nixlore.dev>
References: <11721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11721#issuecomment-164762203
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With numpy 1.10.2 and scipy 0.16.1 the following test fails with Python 2.7:

```
======================================================================
ERROR: test_user (test_catalog.TestCatalogPath)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/dsx814jghjypygwl6vvmcz1kqvkrkzyi-python2.7-numpy-1.10.2/lib/python2.7/site-packages/numpy/testing/decorators.py", line 146, in skipper_func
    return f(*args, **kwargs)
  File "/nix/store/mx74p08j9r47gdvia0qp03aync9r4y5q-python2.7-scipy-0.16.1/lib/python2.7/site-packages/scipy/weave/tests/test_catalog.py", line 235, in test_user
    d,f = os.path.split(path)
  File "/nix/store/3q0y8dzdr5a09n4rzwxhc8y0mb29n49l-python-2.7.11/lib/python2.7/posixpath.py", line 85, in split
    i = p.rfind('/') + 1
AttributeError: 'NoneType' object has no attribute 'rfind'
```
