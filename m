From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tensorflow cannot find libcusolver.so.8.0
Date: Tue, 26 Sep 2017 09:49:07 +0000
Message-ID: <29798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29798
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Tensorflow compiles fine, but when loading it from python, one gets:
```
Traceback (most recent call last):
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow.py", line 41, in <module>
    from tensorflow.python.pywrap_tensorflow_internal import *
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow_internal.py", line 28, in <module>
    _pywrap_tensorflow_internal = swig_import_helper()
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow_internal.py", line 24, in swig_import_helper
    _mod = imp.load_module('_pywrap_tensorflow_internal', fp, pathname, description)
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/imp.py", line 242, in load_module
    return load_dynamic(name, filename, file)
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/imp.py", line 342, in load_dynamic
    return _load(spec)
ImportError: libcusolver.so.8.0: cannot open shared object file: No such file or directory

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "main_lm.py", line 1, in <module>
    import TypedFlow.typedflow_rts as tyf
  File "/home/xbejea/repo/gu/StackRNN/TypedFlow/typedflow_rts.py", line 1, in <module>
    import tensorflow as tf
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/site-packages/tensorflow/__init__.py", line 24, in <module>
    from tensorflow.python import *
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/site-packages/tensorflow/python/__init__.py", line 49, in <module>
    from tensorflow.python import pywrap_tensorflow
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow.py", line 52, in <module>
    raise ImportError(msg)
ImportError: Traceback (most recent call last):
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow.py", line 41, in <module>
    from tensorflow.python.pywrap_tensorflow_internal import *
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow_internal.py", line 28, in <module>
    _pywrap_tensorflow_internal = swig_import_helper()
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow_internal.py", line 24, in swig_import_helper
    _mod = imp.load_module('_pywrap_tensorflow_internal', fp, pathname, description)
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/imp.py", line 242, in load_module
    return load_dynamic(name, filename, file)
  File "/nix/store/66ixvph9af5dx71126c2mp8gl1kkc8g7-python3-3.6.2-env/lib/python3.6/imp.py", line 342, in load_dynamic
    return _load(spec)
ImportError: libcusolver.so.8.0: cannot open shared object file: No such file or directory
```
### Steps to reproduce

Attempt to load tensorflow from python.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

Fedora

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.6

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

commit 01d53df77f26d0e87fea568c612f3aec8280a266

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29798
