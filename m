From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix libtool issue #18147 by stripping libtool *.la files
Date: Wed, 31 Aug 2016 13:59:09 +0000
Message-ID: <18148.c243772914@nixpkgs.nixlore.dev>
In-Reply-To: <18148@nixpkgs.nixlore.dev>
References: <18148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18148#issuecomment-243772914
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelmo  no, rpy2 is broken by itself and block the pull request.

If I try to compile it alone from the master edge I got the same error :

 nix-build ./ -A pythonPackages.rpy2

strip:/nix/store/k5fx7f69mm9falb6za1hs5lfphd4ix3w-python2.7-rpy2-2.8.2/lib/python2.7/site-packages/rpy2-2.8.2.dist-info/WHEEL: File format not recognized
patching script interpreter paths in /nix/store/k5fx7f69mm9falb6za1hs5lfphd4ix3w-python2.7-rpy2-2.8.2
running install tests
Traceback (most recent call last):
  File "/nix/store/98k1k047r1lz1wk1h8ywcxldnrvhyql7-python-2.7.12/lib/python2.7/runpy.py", line 174, in _run_module_as_main
    "__main__", fname, loader, pkg_name)
  File "/nix/store/98k1k047r1lz1wk1h8ywcxldnrvhyql7-python-2.7.12/lib/python2.7/runpy.py", line 72, in _run_code
    exec code in run_globals
  File "/nix/store/k5fx7f69mm9falb6za1hs5lfphd4ix3w-python2.7-rpy2-2.8.2/lib/python2.7/site-packages/rpy2/tests.py", line 23, in <module>
    import rpy2.tests_rpy_classic
  File "/nix/store/k5fx7f69mm9falb6za1hs5lfphd4ix3w-python2.7-rpy2-2.8.2/lib/python2.7/site-packages/rpy2/tests_rpy_classic.py", line 3, in <module>
    import rpy2.rpy_classic as rpy
  File "/nix/store/k5fx7f69mm9falb6za1hs5lfphd4ix3w-python2.7-rpy2-2.8.2/lib/python2.7/site-packages/rpy2/rpy_classic.py", line 5, in <module>
    import rpy2.rinterface as ri
  File "/nix/store/k5fx7f69mm9falb6za1hs5lfphd4ix3w-python2.7-rpy2-2.8.2/lib/python2.7/site-packages/rpy2/rinterface/__init__.py", line 92, in <module>
    from rpy2.rinterface._rinterface import (baseenv,
ImportError: libreadline.so.6: cannot open shared object file: No such file or directory
builder for ‘/nix/store/2c66pfhnqymklhpil92yvjmii82bww19-python2.7-rpy2-2.8.2.drv’ failed with exit code 1
error: build of ‘/nix/store/2c66pfhnqymklhpil92yvjmii82bww19-python2.7-rpy2-2.8.2.drv’ failed
