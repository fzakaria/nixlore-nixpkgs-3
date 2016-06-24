From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.rpy2 doesn't install correctly
Date: Fri, 24 Jun 2016 23:02:38 +0000
Message-ID: <16485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16485
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With python27, the tests don't seem to run, but with python35, they fail due to missing libreadline.so.6:

$ nix-build -A python35Packages.rpy2
```
...
ImportError: Failed to import test module: rpy.tests
Traceback (most recent call last):
  File "/nix/store/w9gwivwr7ih57b4y1dfhv64xy316p5qn-python3-3.5.1/lib/python3.5/unittest/loader.py", line 428, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/w9gwivwr7ih57b4y1dfhv64xy316p5qn-python3-3.5.1/lib/python3.5/unittest/loader.py", line 369, in _get_module_from_name
    __import__(name)
  File "/tmp/nix-build-python3.5-rpy2-2.5.6.drv-0/rpy2-2.5.6/rpy/tests.py", line 23, in <module>
    import rpy2.tests_rpy_classic
  File "/nix/store/za1c8jf3r7ww442wh06madf9v6ax9ap9-python3.5-rpy2-2.5.6/lib/python3.5/site-packages/rpy2/tests_rpy_classic.py", line 3, in <module>
    import rpy2.rpy_classic as rpy
  File "/nix/store/za1c8jf3r7ww442wh06madf9v6ax9ap9-python3.5-rpy2-2.5.6/lib/python3.5/site-packages/rpy2/rpy_classic.py", line 5, in <module>
    import rpy2.rinterface as ri
  File "/nix/store/za1c8jf3r7ww442wh06madf9v6ax9ap9-python3.5-rpy2-2.5.6/lib/python3.5/site-packages/rpy2/rinterface/__init__.py", line 101, in <module>
    from rpy2.rinterface._rinterface import *
ImportError: libreadline.so.6: cannot open shared object file: No such file or directory

----------------------------------------------------------------------
Ran 141 tests in 0.032s

FAILED (errors=13)
```
Running without the tests also doesn't work for other reasons (at least buildInputs that should be propagated but aren't):
```
>>> from rpy2.robjects.packages import importr
/bin/sh: 1: R: not found
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/86h3is22ql94lirb1j1pl5cvz6kfyyv7-python3.5-rpy2-2.5.6/lib/python3.5/site-packages/rpy2/robjects/__init__.py", line 15, in <module>
    import rpy2.rinterface as rinterface
  File "/nix/store/86h3is22ql94lirb1j1pl5cvz6kfyyv7-python3.5-rpy2-2.5.6/lib/python3.5/site-packages/rpy2/rinterface/__init__.py", line 48, in <module>
    "R_HOME not defined, and no R command in the PATH."
RuntimeError: R_HOME not defined, and no R command in the PATH.
```
Currently using 16.09pre83147.df89584 on Ubuntu.

I'm building some other stuff but it doesn't strictly require this package, so I'm not sure I have time to look into this at the moment.

cc @joelmo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16485
