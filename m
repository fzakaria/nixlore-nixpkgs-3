From: "skyler-oakeson" <skyler-oakeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gensim: gensim-4.3.3 not supported for interpreter python3.13
Date: Mon, 15 Sep 2025 20:40:28 +0000
Message-ID: <428573.c3293879643@nixpkgs.nixlore.dev>
In-Reply-To: <428573@nixpkgs.nixlore.dev>
References: <428573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428573#issuecomment-3293879643
X-GitHub-Login: skyler-oakeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution I found to this probelm is to use the python311 interpreter. It has to be older than 3.12 as detailed here in gensim's nix builder.
```nix
  # C code generated with CPython3.12 does not work cython_0.
  disabled = !(pythonOlder "3.12");
```
```nix
{
  pkgs ? import <nixpkgs> { },
  ...
}:
pkgs.mkShell {
  packages = [
    (pkgs.python311.withPackages (
      python-pkgs: with python-pkgs; [
        gensim
      ]
    ))
  ];
}
```
The next problem I run into when using this method is the same error I run into when I tried packaging it myself.
```sh
ERROR Backend subprocess exited when trying to invoke build_wheel
error: builder for '/nix/store/qkiipls40a5rgnxzl9dgxmkw2jjpvq6f-python3.11-gensim-4.3.3.drv' failed with exit code 1;
       last 25 log lines:
       > gcc -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/9bzwn5qvvgmczx0ilxacisf7cqiqlz9j-python3-3.11.13/include/python3.11 -I/nix/store/cm8yqvpjqpv3zmx3ll4kjnxz0bwyda67-python3.11-numpy-2.3.2/lib/python3.11/site-packages/numpy/_core/include -c gensim/models/word2vec_inner.c -o build/temp.linux-x86_64-cpython-311/gensim/models/word2vec_inner.o
       > In file included from /nix/store/9bzwn5qvvgmczx0ilxacisf7cqiqlz9j-python3-3.11.13/include/python3.11/Python.h:38,
       >                  from gensim/models/word2vec_inner.c:25:
       > gensim/models/word2vec_inner.c: In function ‘__pyx_f_5numpy_PyDataType_SHAPE’:
       > gensim/models/word2vec_inner.c:9364:39: error: ‘PyArray_Descr’ {aka ‘struct _PyArray_Descr’} has no member named ‘subarray’
       >  9364 |     __Pyx_INCREF(((PyObject*)__pyx_v_d->subarray->shape));
       >       |                                       ^~
       > /nix/store/9bzwn5qvvgmczx0ilxacisf7cqiqlz9j-python3-3.11.13/include/python3.11/pyport.h:24:38: note: in definition of macro ‘_Py_CAST’
       >    24 | #define _Py_CAST(type, expr) ((type)(expr))
       >       |                                      ^~~~
       > /nix/store/9bzwn5qvvgmczx0ilxacisf7cqiqlz9j-python3-3.11.13/include/python3.11/object.h:506:35: note: in expansion of macro ‘_PyObject_CAST’
       >   506 | #  define Py_INCREF(op) Py_INCREF(_PyObject_CAST(op))
       >       |                                   ^~~~~~~~~~~~~~
       > gensim/models/word2vec_inner.c:1447:27: note: in expansion of macro ‘Py_INCREF’
       >  1447 |   #define __Pyx_INCREF(r) Py_INCREF(r)
       >       |                           ^~~~~~~~~
       > gensim/models/word2vec_inner.c:9364:5: note: in expansion of macro ‘__Pyx_INCREF’
       >  9364 |     __Pyx_INCREF(((PyObject*)__pyx_v_d->subarray->shape));
       >       |     ^~~~~~~~~~~~
       > gensim/models/word2vec_inner.c:9365:36: error: ‘PyArray_Descr’ {aka ‘struct _PyArray_Descr’} has no member named ‘subarray’
       >  9365 |     __pyx_r = ((PyObject*)__pyx_v_d->subarray->shape);
       >       |                                    ^~
       > error: command '/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/gcc' failed with exit code 1
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/qkiipls40a5rgnxzl9dgxmkw2jjpvq6f-python3.11-gensim-4.3.3.drv'.
error: 1 dependencies of derivation '/nix/store/6nmha1l6rdn12nswpkb60bxrlh7z5lsg-python3-3.11.13-env.drv' failed to build
```
