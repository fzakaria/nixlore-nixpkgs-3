From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pymc3 does not run under nixos
Date: Thu, 04 Jun 2020 16:40:20 +0000
Message-ID: <73051.c638972056@nixpkgs.nixlore.dev>
In-Reply-To: <73051@nixpkgs.nixlore.dev>
References: <73051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73051#issuecomment-638972056
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS:
```
$ nix-shell -p "python3.withPackages (pkgs: [ pkgs.pymc3 ])" -I nixpkgs=~/nixpkgs
$ python3 -c 'import pymc3'
You can find the C code in this temporary file: /run/user/1234/theano_compilation_error_cefl4ub_
Traceback (most recent call last):
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/theano/gof/lazylinker_c.py", line 81, in <module>
    actual_version, force_compile, _need_reload))
ImportError: Version check of the existing lazylinker compiled file. Looking for version 0.211, but found None. Extra debug information: force_compile=False, _need_reload=True

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/theano/gof/lazylinker_c.py", line 105, in <module>
    actual_version, force_compile, _need_reload))
ImportError: Version check of the existing lazylinker compiled file. Looking for version 0.211, but found None. Extra debug information: force_compile=False, _need_reload=True

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/pymc3/__init__.py", line 5, in <module>
    from .distributions import *
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/pymc3/distributions/__init__.py", line 1, in <module>
    from . import timeseries
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/pymc3/distributions/timeseries.py", line 2, in <module>
    import theano.tensor as tt
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/theano/__init__.py", line 110, in <module>
    from theano.compile import (
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/theano/compile/__init__.py", line 12, in <module>
    from theano.compile.mode import *
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/theano/compile/mode.py", line 11, in <module>
    import theano.gof.vm
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/theano/gof/vm.py", line 674, in <module>
    from . import lazylinker_c
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/theano/gof/lazylinker_c.py", line 140, in <module>
    preargs=args)
  File "/nix/store/4q2lr2k4jxflf8c85f61jrqgjayg0hnx-python3-3.7.7-env/lib/python3.7/site-packages/theano/gof/cmodule.py", line 2396, in compile_str
    (status, compile_stderr.replace('\n', '. ')))
Exception: Compilation failed (return status=1): impure path `/run/user/1234/ccr71vvo.o' used in link. collect2: error: ld returned 1 exit status. 
>>>
```
