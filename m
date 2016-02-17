From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fs: fix to make it work on Python3
Date: Wed, 17 Feb 2016 13:22:21 +0000
Message-ID: <13066.c185202862@nixpkgs.nixlore.dev>
In-Reply-To: <13066@nixpkgs.nixlore.dev>
References: <13066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13066#issuecomment-185202862
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you enable tests and build with Python 3.5 you get
```
running install tests
E
======================================================================
ERROR: fs (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: fs
Traceback (most recent call last):
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/loader.py", line 462, in _find_test_path
    package = self._get_module_from_name(name)
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/loader.py", line 369, in _get_module_from_name
    __import__(name)
  File "/tmp/nix-build-python3.5-fs-0.5.4.drv-0/fs-0.5.4/fs/__init__.py", line 22, in <module>
    from fs import errors
  File "/tmp/nix-build-python3.5-fs-0.5.4.drv-0/fs-0.5.4/fs/errors.py", line 220
    except ResourceNotFoundError, e:
                                ^
SyntaxError: invalid syntax


----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
```
When importing the package `__init__.py` is run which fails because a module that it loads is not compatible with Python 3.x. This particular problem is easy to fix though, but should be done upstream.
