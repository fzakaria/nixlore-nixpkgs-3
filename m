From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pymc3 does not run under nixos
Date: Sat, 23 Nov 2019 19:59:40 +0000
Message-ID: <73051.c557828375@nixpkgs.nixlore.dev>
In-Reply-To: <73051@nixpkgs.nixlore.dev>
References: <73051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73051#issuecomment-557828375
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc: @bcdarwin

I'm having some trouble with forcing the compilation to occur during the patchPhase.  Here's what I have:
```
  postPatch = ''
    substituteInPlace theano/configdefaults.py \
      --replace 'StrParam(param, is_valid=warn_cxx)' 'StrParam('\'''${cxx_compiler}'\''', is_valid=warn_cxx)' \
      --replace 'rc == 0 and config.cxx != ""' 'config.cxx != ""' \
      --replace "home = os.getenv('HOME')" "home = os.getenv('NIX_THEANO_HOME')"
  '' + stdenv.lib.optionalString cudaSupport ''
    substituteInPlace theano/configdefaults.py \
      --replace 'StrParam(get_cuda_root)' 'StrParam('\'''${cudatoolkit}'\''')'
  '' + stdenv.lib.optionalString cudnnSupport ''
    substituteInPlace theano/configdefaults.py \
      --replace 'StrParam(default_dnn_base_path)' 'StrParam('\'''${cudnn}'\''')'
  '' + ''
    TMPDIR=$out/theano
    NIX_THEANO_HOME=$out/theano
    HOME=$out/theano
    python -c "import theano"
  '';
```
As you can see, I'm trying to prevent theano from looking at HOME (but it does anyway, and I haven't figured out why yet), but beyond that, I'm also getting a compilation error:
```
You can find the C code in this temporary file: /nix/store/q2nph5dnaagqvf82cky1ixsqiz71pv5w-python3.7-Theano-1.0.4/theano/theano_compilation_error_57yanbeq
Traceback (most recent call last):
  File "/build/Theano-1.0.4/theano/gof/lazylinker_c.py", line 81, in <module>
    actual_version, force_compile, _need_reload))
ImportError: Version check of the existing lazylinker compiled file. Looking for version 0.211, but found None. Extra debug information: force_compile=False, _need_reload=True

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/Theano-1.0.4/theano/gof/lazylinker_c.py", line 105, in <module>
    actual_version, force_compile, _need_reload))
ImportError: Version check of the existing lazylinker compiled file. Looking for version 0.211, but found None. Extra debug information: force_compile=False, _need_reload=True

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/build/Theano-1.0.4/theano/__init__.py", line 110, in <module>
    from theano.compile import (
  File "/build/Theano-1.0.4/theano/compile/__init__.py", line 12, in <module>
    from theano.compile.mode import *
  File "/build/Theano-1.0.4/theano/compile/mode.py", line 11, in <module>
    import theano.gof.vm
  File "/build/Theano-1.0.4/theano/gof/vm.py", line 674, in <module>
    from . import lazylinker_c
  File "/build/Theano-1.0.4/theano/gof/lazylinker_c.py", line 140, in <module>
    preargs=args)
  File "/build/Theano-1.0.4/theano/gof/cmodule.py", line 2396, in compile_str
    (status, compile_stderr.replace('\n', '. ')))
Exception: Compilation failed (return status=1): /nix/store/q2nph5dnaagqvf82cky1ixsqiz71pv5w-python3.7-Theano-1.0.4/theano/.theano/compiledir_Linux-4.19.80-x86_64-with-glibc2.2.5--3.7.5-64/lazylinker_ext/mod.cpp:2:10: fatal error: theano_mod_helper.h: No such file or directory.  #include "theano_mod_helper.h".           ^~~~~~~~~~~~~~~~~~~~~. compilation terminated..
builder for '/nix/store/p90hbc1clf828pbrq8wazqwrb478yxc0-python3.7-Theano-1.0.4.drv' failed with exit code 1
```
I can't figure out why the environment would be so much different that it can't find a quoted include.  I thought about using an environment variable to manually tell it where the include is, but I'm not aware of an environment variable to override the `-iquote` behavior.  All of the usual suspects only override `-I/-isystem` behavior.
