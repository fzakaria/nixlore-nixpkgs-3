From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] conan: init at 0.21.2
Date: Thu, 13 Apr 2017 20:22:11 +0000
Message-ID: <24865.c294011557@nixpkgs.nixlore.dev>
In-Reply-To: <24865@nixpkgs.nixlore.dev>
References: <24865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24865#issuecomment-294011557
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Edited)
Np, although it doesn't build on all architectures on hydra 😢

[Builds on x86_64](https://hydra.nixos.org/build/51568646), but [doesn't on i686](https://hydra.nixos.org/build/51568638) due to a cached failure. The linked reproduce script builds fine, probably because I'm on 64 bit.
Will the `conan` package be still available to build from source from the `nixpkgs-unstable` channel for 32bit users?

------

More specifically, it's because the transitive dependency `python2.7-astroid-1.4.9` (required by conan's direct dependency `python2.7-pylint-1.6.5`) doesn't pass all tests.
There is an updated version `astroid-1.5.1` available from github.

-----------

So I'm not sure what should be done further:
* change conan's or astroids platform to `x86_64`
* disable `doCheck` for the `astroid` package
* update astroid to new version

------------
```shell
running install tests
............s..................................ssssssssss........s........................................................................s.....................................sssssssssssssssss.........sss.s...............................ss....s....................................s...............s..sss/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_protocols.py:165: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  node.root().locals['__all__'] = [node.value]
........ss....ssssss...........sss.F/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:59: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  a1 = module.locals['a'][0]
/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:60: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  a2 = module.locals['a'][1]
/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:61: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  a3 = module.locals['a'][2]
/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:62: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  a4 = module.locals['a'][3]
/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:63: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  a5 = module.locals['a'][4]
/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:64: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  a6 = module.locals['a'][5]
./tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:39: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  xass1 = module.locals['x'][0]
./tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:87: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  f1 = module.locals['exclusive_func2'][0]
/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:88: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  f2 = module.locals['exclusive_func2'][1]
/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:89: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  f3 = module.locals['exclusive_func2'][2]
/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_utils.py:90: PendingDeprecationWarning: locals is deprecated and will be removed in astroid 2.0, use the function 'get_locals()' instead.
  f4 = module.locals['exclusive_func2'][3]
...............................................
======================================================================
FAIL: test_from_imports (astroid.tests.test_unittest_brain.SixBrainTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-astroid-1.4.9.drv-0/astroid-1.4.9/astroid/tests/test_unittest_brain.py", line 276, in test_from_imports
    self.assertIsInstance(inferred, nodes.ClassDef)
AssertionError: YES is not an instance of <class 'astroid.scoped_nodes.ClassDef'>

----------------------------------------------------------------------
Ran 388 tests in 4.300s

FAILED (failures=1, skipped=53)
builder for ‘/nix/store/s1rj91jaxj45968scl6whxijdpf3f1sd-python2.7-astroid-1.4.9.drv’ failed with exit code 1
```
