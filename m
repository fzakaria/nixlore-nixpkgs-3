From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tensorflow: undefined symbols in python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/_model_ops.so
Date: Mon, 13 Jan 2020 15:10:01 +0000
Message-ID: <77626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77626
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Tensorflow 1.15.0 on current unstable commit (e.g. 59c4035e58e) fails to load the shared library `lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/_model_ops.so`. It tries to find the symbol `_ZNK10tensorflow12tensorforest20DecisionTreeResource12TraverseTreeERKSt10unique_ptrINS0_13TensorDataSetESt14default_deleteIS3_EEiPiPNS0_8TreePathE`, fails and bails out.

The missing symbol demangles to: `tensorflow::tensorforest::DecisionTreeResource::TraverseTree(std::unique_ptr<tensorflow::tensorforest::TensorDataSet, std::default_delete<tensorflow::tensorforest::TensorDataSet> > const&, int, int*, tensorflow::tensorforest::TreePath*) const`

**To Reproduce**
Steps to reproduce the behavior:
`nix-shell -I nixpkgs=. -E 'with import <nixpkgs> {}; (python3.withPackages (p: [p.tensorflow])).env' --run "python -c 'from tensorflow.contrib import tensor_forest'"`
```bash
$ nix-shell -I nixpkgs=. -E 'with import <nixpkgs> {}; (python3.withPackages (p: [p.tensorflow])).env' --run "python -c 'from tensorflow.contrib import tensor_forest'"
WARNING:root:Limited tf.compat.v2.summary API due to missing TensorBoard installation.
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<frozen importlib._bootstrap>", line 1019, in _handle_fromlist
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow/__init__.py", line 50, in __getattr__
    module = self._load()
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow/__init__.py", line 44, in _load
    module = _importlib.import_module(self.__name__)
  File "/nix/store/bzvpdbzdy3a1qba8f9ynrzyz811c10pp-python3-3.7.6/lib/python3.7/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/__init__.py", line 90, in <module>
    from tensorflow.contrib import tensor_forest
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/__init__.py", line 21, in <module>
    from tensorflow.contrib.tensor_forest.client import *
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/__init__.py", line 21, in <module>
    from tensorflow.contrib.tensor_forest.client import *
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/client/__init__.py", line 22, in <module>
    from tensorflow.contrib.tensor_forest.client import random_forest
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/client/random_forest.py", line 27, in <module>
    from tensorflow.contrib.tensor_forest.python import tensor_forest
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/__init__.py", line 21, in <module>
    from tensorflow.contrib.tensor_forest.python import tensor_forest
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/tensor_forest.py", line 30, in <module>
    from tensorflow.contrib.tensor_forest.python.ops import model_ops
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/model_ops.py", line 42, in <module>
    resource_loader.get_path_to_datafile("_model_ops.so"))
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/util/loader.py", line 56, in load_op_library
    ret = load_library.load_op_library(path)
  File "/nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/python/framework/load_library.py", line 61, in load_op_library
    lib_handle = py_tf.TF_LoadLibrary(library_filename)
tensorflow.python.framework.errors_impl.NotFoundError: /nix/store/nyx0n2hpw40n90izaxfv77qjqdpfrijk-python3-3.7.6-env/lib/python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/_model_ops.so: undefined symbol: _ZNK10tensorflow12tensorforest20DecisionTreeResource12TraverseTreeERKSt10unique_ptrINS0_13TensorDataSetESt14default_deleteIS3_EEiPiPNS0_8TreePathE
```
**Expected behavior**
The import should succeed as it did with TF 1.14.0.

**Additional context**
I tried reproducing this with the official TF 1.15.0 docker image but failed so it seems like a unique nipxkgs issue.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - tensorflow
  - python3Packages.tensorflow
```
cc @timokau @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77626
