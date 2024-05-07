From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PyCharm Python debugger CPython extension fails on NixOS
Date: Tue, 07 May 2024 05:34:26 +0000
Message-ID: <29807.c2097483440@nixpkgs.nixlore.dev>
In-Reply-To: <29807@nixpkgs.nixlore.dev>
References: <29807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29807#issuecomment-2097483440
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and solutions to this, 5 years later ;)?

here is an error report from the current version:

```
Non-zero exit code (1):

_pydevd_frame_eval/pydevd_frame_evaluator_39_310.c:771:10: fatal error: code.h: No such file or directory
771 | #include "code.h"
     |          ^~~~~~~~
compilation terminated.

Traceback (most recent call last):
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/unixccompiler.py", line 185, in _compile
    self.spawn(compiler_so + cc_args + [src, '-o', obj] + extra_postargs)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/ccompiler.py", line 1041, in spawn
    spawn(cmd, dry_run=self.dry_run, **kwargs)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/spawn.py", line 70, in spawn
    raise DistutilsExecError(
distutils.errors.DistutilsExecError: command '/nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0/bin/gcc' failed with exit code 1

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/core.py", line 201, in run_commands
    dist.run_commands()
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/dist.py", line 969, in run_commands
    self.run_command(cmd)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/dist.py", line 963, in run_command
    super().run_command(command)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
    cmd_obj.run()
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/command/build_ext.py", line 89, in run
    _build_ext.run(self)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/command/build_ext.py", line 345, in run
    self.build_extensions()
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/command/build_ext.py", line 467, in build_extensions
    self._build_extensions_serial()
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/command/build_ext.py", line 493, in _build_extensions_serial
    self.build_extension(ext)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/command/build_ext.py", line 250, in build_extension
    _build_ext.build_extension(self, ext)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/command/build_ext.py", line 548, in build_extension
    objects = self.compiler.compile(
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/ccompiler.py", line 600, in compile
    self._compile(obj, src, ext, cc_args, extra_postargs, pp_opts)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/unixccompiler.py", line 187, in _compile
    raise CompileError(msg)
distutils.errors.CompileError: command '/nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0/bin/gcc' failed with exit code 1

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/7q9fvn5zc7kbsas1x6652pfwcz575dgy-pycharm-community-2023.2.3/pycharm-community/plugins/python-ce/helpers/pydev/setup_cython.py", line 143, in build_extension
    setup(
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/__init__.py", line 103, in setup
    return distutils.core.setup(**attrs)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/core.py", line 185, in setup
    return run_commands(dist)
  File "/home/tom/.cache/pypoetry/virtualenvs/mainline-alpha-rICXwQHJ-py3.10/lib/python3.10/site-packages/setuptools/_distutils/core.py", line 215, in run_commands
    raise SystemExit("error: " + str(msg))
SystemExit: error: command '/nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0/bin/gcc' failed with exit code 1

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/7q9fvn5zc7kbsas1x6652pfwcz575dgy-pycharm-community-2023.2.3/pycharm-community/plugins/python-ce/helpers/pydev/setup_cython.py", line 151, in build_extension
    os.remove(new_pyx_file)
UnboundLocalError: local variable 'new_pyx_file' referenced before assignment

During handling of the above exception, another exception occurred:

...

error: command '/nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0/bin/gcc' failed with exit code 1


```

I am not sure if its 100% correct, because pycharm only lets me copy a totally mangled up error report so I did code beautification using an LLM on it. I think its accurate though on first glance...

@GenericNerdyUsername
@tymscar
