From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Contrib shared library not found with TensorFlow
Date: Fri, 21 Sep 2018 14:49:05 +0000
Message-ID: <47131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47131
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to use TensorFlow contribs from Nix ends up looking for `libforestproto.so` and can't find it.

### Steps to reproduce

In a TensorFlow program, do something like

`from tensorflow.contrib.framework.python.ops import add_arg_scope`

This gives:

    from tcn import TemporalConvNet
      File "/anomaly/TCN/tcn.py", line 4, in <module>
	from tensorflow.contrib.framework.python.ops import add_arg_scope
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/__init__.py", line 86, in <module>
	from tensorflow.contrib import tensor_forest
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/__init__.py", line 21, in <module>
	from tensorflow.contrib.tensor_forest.client import *
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/client/__init__.py", line 22, in <module>
	from tensorflow.contrib.tensor_forest.client import random_forest
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/client/random_forest.py", line 27, in <module>
	from tensorflow.contrib.tensor_forest.python import tensor_forest
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/python/__init__.py", line 21, in <module>
	from tensorflow.contrib.tensor_forest.python import tensor_forest
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/python/tensor_forest.py", line 29, in <module>
	from tensorflow.contrib.tensor_forest.python.ops import data_ops
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/python/ops/data_ops.py", line 20, in <module>
	from tensorflow.contrib.tensor_forest.python.ops import tensor_forest_ops
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/python/ops/tensor_forest_ops.py", line 28, in <module>
	resource_loader.get_path_to_datafile('_tensor_forest_ops.so'))
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/util/loader.py", line 56, in load_op_library
	ret = load_library.load_op_library(path)
      File "/nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/python/framework/load_library.py", line 56, in load_op_library
	lib_handle = py_tf.TF_LoadLibrary(library_filename)
    tensorflow.python.framework.errors_impl.NotFoundError: libforestprotos.so: cannot open shared object file: No such file or directory

What happens is that it tries do dlopen `_tensor_forest_ops.so`, which has a depenency on `libforestprotos.so`:

    # ldd /nix/store/6qwz85c73as9qdyr5llzcpj9aja8rrf2-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/python/ops/_tensor_forest_ops.so
	linux-vdso.so.1 (0x00007ffde179e000)
	libforestprotos.so => not found
	libtensorflow_framework.so => /nix/store/5bkq6sd9h057dgy0i0zqdv7hw2lq8wvv-python3.6-tensorflow-1.9.0/lib/python3.6/site-packages/tensorflow/libtensorflow_framework.so (0x00007ff64d0ff000)
	libm.so.6 => /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libm.so.6 (0x00007ff64cd6a000)
	libstdc++.so.6 => /nix/store/zk5zj2307zxaq7dx585yia3dn5k4qlsl-gcc-7.3.0-lib/lib/libstdc++.so.6 (0x00007ff64c9e3000)
	libgcc_s.so.1 => /nix/store/zk5zj2307zxaq7dx585yia3dn5k4qlsl-gcc-7.3.0-lib/lib/libgcc_s.so.1 (0x00007ff64c7cb000)
	libc.so.6 => /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (0x00007ff64c417000)
	libdl.so.2 => /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libdl.so.2 (0x00007ff64c213000)
	libpthread.so.0 => /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libpthread.so.0 (0x00007ff64bff4000)
	/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007ff64e050000)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.93-linuxkit-aufs, Alpine Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixpkgs-19.03pre152822.f1737fa6466"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47131
