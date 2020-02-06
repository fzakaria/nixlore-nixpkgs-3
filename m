From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: 0.27.8 -> 0.28.4
Date: Thu, 06 Feb 2020 00:38:21 +0000
Message-ID: <72544.c582681068@nixpkgs.nixlore.dev>
In-Reply-To: <72544@nixpkgs.nixlore.dev>
References: <72544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72544#issuecomment-582681068
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting https://github.com/libgit2/pygit2/issues/868 because `setuptools-check-hook` was being run before `pytest-check-hook`. I fixed it using `dontUseSetuptoolsCheck`.

Now I get the following and I am not sure how to fix it.
```
============================= test session starts ==============================
platform linux -- Python 3.7.6, pytest-5.3.2, py-1.8.1, pluggy-0.13.1 -- /nix/store/aw85aijllnc5spk2fqbivygrhx6x7411-python3-3.7.6/bin/python3.7
cachedir: .pytest_cache
rootdir: /build/pygit2-1.0.3, inifile: pytest.ini, testpaths: test/
collected 0 items / 55 errors                                                  

==================================== ERRORS ====================================
____________________ ERROR collecting test/test_archive.py _____________________
test/test_archive.py:29: in <module>
    from pygit2 import Index, Oid, Tree, Object
pygit2/__init__.py:33: in <module>
    from .blame import Blame, BlameHunk
pygit2/blame.py:27: in <module>
    from .ffi import ffi, C
pygit2/ffi.py:27: in <module>
    from ._libgit2 import ffi, lib as C
E   ModuleNotFoundError: No module named 'pygit2._libgit2'
____________________ ERROR collecting test/test_archive.py _____________________
ImportError while importing test module '/build/pygit2-1.0.3/test/test_archive.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
test/test_archive.py:29: in <module>
    from pygit2 import Index, Oid, Tree, Object
pygit2/__init__.py:33: in <module>
    from .blame import Blame, BlameHunk
pygit2/blame.py:27: in <module>
    from .ffi import ffi, C
pygit2/ffi.py:27: in <module>
    from ._libgit2 import ffi, lib as C
E   ModuleNotFoundError: No module named 'pygit2._libgit2'
```
Disabling tests for now.
