From: "gabysbrain" <gabysbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Tue, 06 Nov 2018 14:47:50 +0000
Message-ID: <45463.c436277989@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-436277989
X-GitHub-Login: gabysbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I'm sort of lost. But here is the full error on 18.09.
```
You can find the C code in this temporary file: /run/user/1000/theano_compilation_error_9zwp5irb

---------------------------------------------------------------------------
ImportError                               Traceback (most recent call last)
/nix/store/n2bbi94d9d9qym8akcjx757kqm7x3ry8-python3.6-Theano-1.0.2/lib/python3.6/site-packages/theano/gof/lazylinker_c.py in <module>()
     80                     version,
---> 81                     actual_version, force_compile, _need_reload))
     82 except ImportError:

ImportError: Version check of the existing lazylinker compiled file. Looking for version 0.211, but found None. Extra debug information: force_compile=False, _need_reload=True

During handling of the above exception, another exception occurred:

ImportError                               Traceback (most recent call last)
/nix/store/n2bbi94d9d9qym8akcjx757kqm7x3ry8-python3.6-Theano-1.0.2/lib/python3.6/site-packages/theano/gof/lazylinker_c.py in <module>()
    104                         version,
--> 105                         actual_version, force_compile, _need_reload))
    106         except ImportError:

ImportError: Version check of the existing lazylinker compiled file. Looking for version 0.211, but found None. Extra debug information: force_compile=False, _need_reload=True

During handling of the above exception, another exception occurred:

Exception                                 Traceback (most recent call last)
<ipython-input-1-652bdaab9372> in <module>()
      4 
      5 import numpy as np
----> 6 import pymc3 as mc
      7 
      8 from bokeh.plotting import figure, show

/nix/store/h1054bj3l73f2qxljn74b7mzd5yqkrj7-python3.6-pymc3-3.5/lib/python3.6/site-packages/pymc3/__init__.py in <module>()
      3 
      4 from .blocking import *
----> 5 from .distributions import *
      6 from .external import *
      7 from .glm import *

/nix/store/h1054bj3l73f2qxljn74b7mzd5yqkrj7-python3.6-pymc3-3.5/lib/python3.6/site-packages/pymc3/distributions/__init__.py in <module>()
----> 1 from . import timeseries
      2 from . import transforms
      3 
      4 from .continuous import Uniform
      5 from .continuous import Flat

/nix/store/h1054bj3l73f2qxljn74b7mzd5yqkrj7-python3.6-pymc3-3.5/lib/python3.6/site-packages/pymc3/distributions/timeseries.py in <module>()
----> 1 import theano.tensor as tt
      2 from theano import scan
      3 
      4 from pymc3.util import get_variable_name
      5 from .continuous import get_tau_sd, Normal, Flat

/nix/store/n2bbi94d9d9qym8akcjx757kqm7x3ry8-python3.6-Theano-1.0.2/lib/python3.6/site-packages/theano/__init__.py in <module>()
    108     object2, utils)
    109 
--> 110 from theano.compile import (
    111     SymbolicInput, In,
    112     SymbolicOutput, Out,

/nix/store/n2bbi94d9d9qym8akcjx757kqm7x3ry8-python3.6-Theano-1.0.2/lib/python3.6/site-packages/theano/compile/__init__.py in <module>()
     10 from theano.compile.function_module import *
     11 
---> 12 from theano.compile.mode import *
     13 
     14 from theano.compile.io import *

/nix/store/n2bbi94d9d9qym8akcjx757kqm7x3ry8-python3.6-Theano-1.0.2/lib/python3.6/site-packages/theano/compile/mode.py in <module>()
      9 import theano
     10 from theano import gof
---> 11 import theano.gof.vm
     12 from theano import config
     13 from six import string_types

/nix/store/n2bbi94d9d9qym8akcjx757kqm7x3ry8-python3.6-Theano-1.0.2/lib/python3.6/site-packages/theano/gof/vm.py in <module>()
    672     if not theano.config.cxx:
    673         raise theano.gof.cmodule.MissingGXX('lazylinker will not be imported if theano.config.cxx is not set.')
--> 674     from . import lazylinker_c
    675 
    676     class CVM(lazylinker_c.CLazyLinker, VM):

/nix/store/n2bbi94d9d9qym8akcjx757kqm7x3ry8-python3.6-Theano-1.0.2/lib/python3.6/site-packages/theano/gof/lazylinker_c.py in <module>()
    138             args = cmodule.GCC_compiler.compile_args()
    139             cmodule.GCC_compiler.compile_str(dirname, code, location=loc,
--> 140                                              preargs=args)
    141             # Save version into the __init__.py file.
    142             init_py = os.path.join(loc, '__init__.py')

/nix/store/n2bbi94d9d9qym8akcjx757kqm7x3ry8-python3.6-Theano-1.0.2/lib/python3.6/site-packages/theano/gof/cmodule.py in compile_str(module_name, src_code, location, include_dirs, lib_dirs, libs, preargs, py_module, hide_symbols)
   2386             # difficult to read.
   2387             raise Exception('Compilation failed (return status=%s): %s' %
-> 2388                             (status, compile_stderr.replace('\n', '. ')))
   2389         elif config.cmodule.compilation_warning and compile_stderr:
   2390             # Print errors just below the command line.

Exception: Compilation failed (return status=1): impure path `/run/user/1000/ccCXVPxS.o' used in link. collect2: error: ld returned 1 exit status. 
```
​
I have run `declare -p | fgrep /run/user/1063`

and the only thing I get is not just `XDG_RUNTIME_DIR`. Here is the full output:
```
declare -x NIX_BUILD_TOP="/run/user/1000"
declare -x TEMP="/run/user/1000"
declare -x TEMPDIR="/run/user/1000"
declare -x TMP="/run/user/1000"
declare -x TMPDIR="/run/user/1000"
declare -x XDG_RUNTIME_DIR="/run/user/1000"
```
I don't see any reference to `$HOME/theano`
