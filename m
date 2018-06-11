From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow is broken.
Date: Mon, 11 Jun 2018 15:56:42 +0000
Message-ID: <41163.c396293832@nixpkgs.nixlore.dev>
In-Reply-To: <41163@nixpkgs.nixlore.dev>
References: <41163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41163#issuecomment-396293832
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But actually using it seems to be broken from master?

My test:
```
$ nix-shell -I nixpkgs="https://github.com/NixOS/nixpkgs/archive/master.tar.gz" -p python36Packages.tensorflow python36 --run python
```
Then trying to import tensorflow by writing: `import tensorflow` and pressing enter.
```
Traceback (most recent call last):
  File "/nix/store/gypplv4ibhj7d448hsnqc7vj1jyr6kx7-python3.6-tensorflow-1.7.1/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow.py", line 58, in <module>
    from tensorflow.python.pywrap_tensorflow_internal import *
  File "/nix/store/gypplv4ibhj7d448hsnqc7vj1jyr6kx7-python3.6-tensorflow-1.7.1/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow_internal.py", line 28, in <module>
    _pywrap_tensorflow_internal = swig_import_helper()
  File "/nix/store/gypplv4ibhj7d448hsnqc7vj1jyr6kx7-python3.6-tensorflow-1.7.1/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow_internal.py", line 24, in swig_import_helper
    _mod = imp.load_module('_pywrap_tensorflow_internal', fp, pathname, description)
  File "/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/lib/python3.6/imp.py", line 243, in load_module
    return load_dynamic(name, filename, file)
  File "/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/lib/python3.6/imp.py", line 343, in load_dynamic
    return _load(spec)
ImportError: libstdc++.so.6: cannot open shared object file: No such file or directory

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/gypplv4ibhj7d448hsnqc7vj1jyr6kx7-python3.6-tensorflow-1.7.1/lib/python3.6/site-packages/tensorflow/__init__.py", line 24, in <module>
    from tensorflow.python import *  # pylint: disable=redefined-builtin
  File "/nix/store/gypplv4ibhj7d448hsnqc7vj1jyr6kx7-python3.6-tensorflow-1.7.1/lib/python3.6/site-packages/tensorflow/python/__init__.py", line 49, in <module>
    from tensorflow.python import pywrap_tensorflow
  File "/nix/store/gypplv4ibhj7d448hsnqc7vj1jyr6kx7-python3.6-tensorflow-1.7.1/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow.py", line 74, in <module>
    raise ImportError(msg)
ImportError: Traceback (most recent call last):
  File "/nix/store/gypplv4ibhj7d448hsnqc7vj1jyr6kx7-python3.6-tensorflow-1.7.1/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow.py", line 58, in <module>
    from tensorflow.python.pywrap_tensorflow_internal import *
  File "/nix/store/gypplv4ibhj7d448hsnqc7vj1jyr6kx7-python3.6-tensorflow-1.7.1/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow_internal.py", line 28, in <module>
    _pywrap_tensorflow_internal = swig_import_helper()
  File "/nix/store/gypplv4ibhj7d448hsnqc7vj1jyr6kx7-python3.6-tensorflow-1.7.1/lib/python3.6/site-packages/tensorflow/python/pywrap_tensorflow_internal.py", line 24, in swig_import_helper
    _mod = imp.load_module('_pywrap_tensorflow_internal', fp, pathname, description)
  File "/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/lib/python3.6/imp.py", line 243, in load_module
    return load_dynamic(name, filename, file)
  File "/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/lib/python3.6/imp.py", line 343, in load_dynamic
    return _load(spec)
ImportError: libstdc++.so.6: cannot open shared object file: No such file or directory


Failed to load the native TensorFlow runtime.

See https://www.tensorflow.org/install/install_sources#common_installation_problems

for some common reasons and solutions.  Include the entire stack trace
above this error message when asking for help.
```
