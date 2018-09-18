From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tensorflow 1.9.0: libforestprotos.so: cannot open shared object file
Date: Tue, 18 Sep 2018 15:49:18 +0000
Message-ID: <46841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46841
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On loading `tensorflow.contrib`, the library `libforestprotos.so` can not be found.

### Steps to reproduce
```
% nix-shell --pure -p 'python36.withPackages (p: with p; [ tensorflowWithCuda ])' --run 'python -c "import tensorflow.contrib"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
...
  File "/nix/store/mwcxhmw4dib7g33ly2hwyxlgqwwha8l8-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/python/ops/tensor_forest_ops.py", line 28, in <module>
    resource_loader.get_path_to_datafile('_tensor_forest_ops.so'))
  File "/nix/store/mwcxhmw4dib7g33ly2hwyxlgqwwha8l8-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/util/loader.py", line 56, in load_op_library
    ret = load_library.load_op_library(path)
  File "/nix/store/mwcxhmw4dib7g33ly2hwyxlgqwwha8l8-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/python/framework/load_library.py", line 56, in load_op_library
    lib_handle = py_tf.TF_LoadLibrary(library_filename)
tensorflow.python.framework.errors_impl.NotFoundError: libforestprotos.so: cannot open shared object file: No such file or directory
```
The file exists in the module directory.
```
% find /nix/store/mwcxhmw4dib7g33ly2hwyxlgqwwha8l8-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/ -iname libforestprotos.so
/nix/store/mwcxhmw4dib7g33ly2hwyxlgqwwha8l8-python3-3.6.6-env/lib/python3.6/site-packages/tensorflow/contrib/tensor_forest/libforestprotos.so
```
## Technical details
```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.09pre150708.083220867c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(bara): `""`
 - channels(root): `"nixos-19.03pre152634.218ce4de508, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46841
