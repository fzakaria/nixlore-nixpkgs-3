From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-cryptography broken
Date: Fri, 07 Aug 2015 09:38:00 +0000
Message-ID: <9157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9157
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `python-cryptography` is an important library, many other software rely on it.

Running through nix-build doesn't give much information, but from a nix-shell:

```
** Error in `/nix
/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/bin/python2.7': double free or corruption
 (fasttop): 0x000000000f9f6b90 ***
======= Backtrace: =========
/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libc.so.6(+0x70d2f)[0x7f6cbd1dbd2f]
/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libc.so.6(+0x760be)[0x7f6cbd1e10be]
/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libc.so.6(+0x76de6)[0x7f6cbd1e1de6]
/nix/store/2jhsvzb11ybswkq07a835ab8xjwf7m1y-openssl-1.0.1p/lib/libcrypto.so.1.0.0(CRYPTO_free+0
x1d)[0x7f6cb4012f0d]
/nix/store/2jhsvzb11ybswkq07a835ab8xjwf7m1y-openssl-1.0.1p/lib/libcrypto.so.1.0.0(+0xd13a2)[0x7
f6cb407d3a2]
/nix/store/2jhsvzb11ybswkq07a835ab8xjwf7m1y-openssl-1.0.1p/lib/libcrypto.so.1.0.0(DSA_free+0x42
)[0x7f6cb407cd62]
/home/lethal/nixpkgs/cryptography-0.6.1/cryptography/hazmat/bindings/__pycache__/_Cryptography_
cffi_36a40ff0x2bad1bae.so(+0x66bb3)[0x7f6cb0f42bb3]
/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/libpython2.7.so.1.0(PyEval_EvalFr
ameEx+0x6494)[0x7f6cbdf3bcd4]
/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/libpython2.7.so.1.0(PyEval_EvalCo
deEx+0x830)[0x7f6cbdf3c680]
/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/libpython2.7.so.1.0(+0x845bc)[0x7
f6cbdeb65bc]
/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/libpython2.7.so.1.0(PyObject_Call
+0x43)[0x7f6cbde84ce3]
/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/libpython2.7.so.1.0(PyObject_Call
FunctionObjArgs+0x137)[0x7f6cbde857c7]
/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/libpython2.7.so.1.0(PyObject_Clea
rWeakRefs+0x22b)[0x7f6cbdefb59b]
/nix/store/hc59zl6cn3vsar6qyzspvzdf7jk1lr11-python2.7-cffi-1.1.2/lib/python2.7/site-packages/_c
ffi_backend.so(+0x7e20)[0x7f6cb2408e20]
/nix/store/ss1aq46xwhnqikq5bjs02sb9xrim2bb3-python-2.7.10/lib/libpython2.7.so.1.0(+0x97afb)[0x7
f6cbdec9afb]
...
```

This is not the full stacktrace but I think the relevant part of it. The cryptography package hasn't been updated since 2014. So I guess the problem is either an openssl, cffi or python update. Or one of those updates has now spoiled a bug in cryptography.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9157
