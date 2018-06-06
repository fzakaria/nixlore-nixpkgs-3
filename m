From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Wed, 06 Jun 2018 00:54:39 +0000
Message-ID: <40395.c394905930@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-394905930
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cairocffi is still broken:
```
============================= test session starts ==============================
platform darwin -- Python 3.6.5, pytest-3.5.1, py-1.5.3, pluggy-0.6.0
rootdir: /nix/store/0xh4m597s9mp4f2b68mx5imbgnbms2hh-python3.6-cairocffi-0.8.1/lib/python3.6/site-packages, inifile:
collected 0 items / 3 errors
==================================== ERRORS ====================================
___________________ ERROR collecting cairocffi/test_cairo.py ___________________
/nix/store/ya6mmnma6h569brxyq8ms4mim9zld2yv-python3.6-py-1.5.3/lib/python3.6/site-packages/py/_path/local.py:668: in pyimport
    __import__(modname)
/nix/store/0xh4m597s9mp4f2b68mx5imbgnbms2hh-python3.6-cairocffi-0.8.1/lib/python3.6/site-packages/cairocffi/__init__.py:43: in <module>
    cairo = dlopen(ffi, 'cairo', 'cairo-2', 'cairo-gobject-2')
/nix/store/0xh4m597s9mp4f2b68mx5imbgnbms2hh-python3.6-cairocffi-0.8.1/lib/python3.6/site-packages/cairocffi/__init__.py:37: in dlopen
    lib = ffi.dlopen(path)
E   OSError: cannot load library '/nix/store/4zcjwnzdw089kvjkzjg0dn4q8dhqwx3z-cairo-1.15.12/lib/libcairo.so.2': dlopen(/nix/store/4zcjwnzdw089kvjkzjg0dn4q8dhqwx3z-cairo-1.15.12/lib/libcairo.so.2, 2): image not found
__________________ ERROR collecting cairocffi/test_pixbuf.py ___________________
/nix/store/ya6mmnma6h569brxyq8ms4mim9zld2yv-python3.6-py-1.5.3/lib/python3.6/site-packages/py/_path/local.py:668: in pyimport
    __import__(modname)
/nix/store/0xh4m597s9mp4f2b68mx5imbgnbms2hh-python3.6-cairocffi-0.8.1/lib/python3.6/site-packages/cairocffi/__init__.py:43: in <module>
    cairo = dlopen(ffi, 'cairo', 'cairo-2', 'cairo-gobject-2')
/nix/store/0xh4m597s9mp4f2b68mx5imbgnbms2hh-python3.6-cairocffi-0.8.1/lib/python3.6/site-packages/cairocffi/__init__.py:37: in dlopen
    lib = ffi.dlopen(path)
E   OSError: cannot load library '/nix/store/4zcjwnzdw089kvjkzjg0dn4q8dhqwx3z-cairo-1.15.12/lib/libcairo.so.2': dlopen(/nix/store/4zcjwnzdw089kvjkzjg0dn4q8dhqwx3z-cairo-1.15.12/lib/libcairo.so.2, 2): image not found
____________________ ERROR collecting cairocffi/test_xcb.py ____________________
/nix/store/ya6mmnma6h569brxyq8ms4mim9zld2yv-python3.6-py-1.5.3/lib/python3.6/site-packages/py/_path/local.py:668: in pyimport
    __import__(modname)
/nix/store/0xh4m597s9mp4f2b68mx5imbgnbms2hh-python3.6-cairocffi-0.8.1/lib/python3.6/site-packages/cairocffi/__init__.py:43: in <module>
    cairo = dlopen(ffi, 'cairo', 'cairo-2', 'cairo-gobject-2')
/nix/store/0xh4m597s9mp4f2b68mx5imbgnbms2hh-python3.6-cairocffi-0.8.1/lib/python3.6/site-packages/cairocffi/__init__.py:37: in dlopen
    lib = ffi.dlopen(path)
E   OSError: cannot load library '/nix/store/4zcjwnzdw089kvjkzjg0dn4q8dhqwx3z-cairo-1.15.12/lib/libcairo.so.2': dlopen(/nix/store/4zcjwnzdw089kvjkzjg0dn4q8dhqwx3z-cairo-1.15.12/lib/libcairo.so.2, 2): image not found
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
=========================== 3 error in 0.60 seconds ============================
builder for '/nix/store/flm8c7fgygmpcraiwhsrnp4l8s22nmwb-python3.6-cairocffi-0.8.1.drv' failed with exit code 2
```
It seems OpenMP is missing in darwin. I'll add it.
```
In file included from /tmp/nix-build-python3.6-qiskit-0.4.15.drv-0/qiskit-0.4.15/src/qiskit-simulator/src/main.cpp:30:
/tmp/nix-build-python3.6-qiskit-0.4.15.drv-0/qiskit-0.4.15/src/qiskit-simulator/src/simulator.hpp:35:10: fatal error: 'omp.h' file not found
#include <omp.h> // OpenMP
         ^~~~~~~
1 error generated.
```
