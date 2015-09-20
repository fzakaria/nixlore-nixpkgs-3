From: "Pamelloes" <Pamelloes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.4 is broken in Darwin Pure-Stdenv
Date: Sun, 20 Sep 2015 02:41:03 +0000
Message-ID: <9952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9952
X-GitHub-Login: Pamelloes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building python 3.4.3 on darwin using pure-stdenc, the build fails with the following error:
```
Traceback (most recent call last):
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/Python-3.4.3/Lib/runpy.py", line 170, in _run_module_as_main
    "__main__", mod_spec)
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/Python-3.4.3/Lib/runpy.py", line 85, in _run_code
    exec(code, run_globals)
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/Python-3.4.3/Lib/ensurepip/__main__.py", line 4, in <module>
    ensurepip._main()
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/Python-3.4.3/Lib/ensurepip/__init__.py", line 209, in _main
    default_pip=args.default_pip,
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/Python-3.4.3/Lib/ensurepip/__init__.py", line 116, in bootstrap
    _run_pip(args + [p[0] for p in _PROJECTS], additional_paths)
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/Python-3.4.3/Lib/ensurepip/__init__.py", line 40, in _run_pip
    import pip
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/tmp78uwfftc/pip-6.0.8-py2.py3-none-any.whl/pip/__init__.py", line 15, in <module>
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/tmp78uwfftc/pip-6.0.8-py2.py3-none-any.whl/pip/vcs/mercurial.py", line 11, in <module>
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/tmp78uwfftc/pip-6.0.8-py2.py3-none-any.whl/pip/download.py", line 30, in <module>
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/tmp78uwfftc/pip-6.0.8-py2.py3-none-any.whl/pip/_vendor/requests/__init__.py", line 58, in <module>
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/tmp78uwfftc/pip-6.0.8-py2.py3-none-any.whl/pip/_vendor/requests/utils.py", line 26, in <module>
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/tmp78uwfftc/pip-6.0.8-py2.py3-none-any.whl/pip/_vendor/requests/compat.py", line 105, in <module>
  File "/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/Python-3.4.3/Lib/urllib/request.py", line 2421, in <module>
    from _scproxy import _get_proxy_settings, _get_proxies
```
A brief search on the internet turns up [this](http://stackoverflow.com/questions/5647023/no-module-named-scproxy-on-osx) Stack Overflow discussion which says that _scproxy is a unique OS X module and proposes a solution for generating it. I'm not quite sure how to go about implementing the listed solution and I have a feeling it won't work in nix. I could probably copy in the module from my system but my understanding is that that would defeat the whole point of having a pure stdenv.

**Edit:** It appears that _scproxy is actually part of the python building process and that its build is failing with:
```
/private/var/folders/rt/rnfdlmg15jdc_28xdcdv02rc0000gn/T/nix-build-python3-3.4.3.drv-0/Python-3.4.3/Modules/_scproxy.c:6:10: fatal error: 'SystemConfiguration/SystemConfiguration.h' file not found
#include <SystemConfiguration/SystemConfiguration.h>
```
It appears that this header now needs to be passed through somehow. I'm not quite sure how to get this to work in pure darwin, though. I will be doing some more research but if someone with more experience could shed some light that would be great. :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9952
