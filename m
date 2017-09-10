From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python35Packages.cffi doesn't compile on nixos-17.09
Date: Sun, 10 Sep 2017 13:36:23 +0000
Message-ID: <29203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29203
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Can no longer build cffi package for python3.5. This particular version is needed because tensorflow expression supports python3.5 only.

## Technical details
tested with nixpkgs commit b50193f0
```
% nix-shell -p python35Packages.cffi
these derivations will be built:
  /nix/store/n247xn2pfnklpf9wgdwg99yg3icka3i0-python3.5-cffi-1.10.0.drv
building path(s) ‘/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0’
unpacking sources
unpacking source archive /nix/store/615xm016ynlcrl8fhacdlqs0hyppzb60-cffi-1.10.0.tar.gz
source root is cffi-1.10.0
setting SOURCE_DATE_EPOCH to timestamp 1490092896 of file cffi-1.10.0/setup.cfg
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-x86_64-3.5
creating build/lib.linux-x86_64-3.5/cffi
copying cffi/vengine_cpy.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/ffiplatform.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/backend_ctypes.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/__init__.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/setuptools_ext.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/cffi_opcode.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/error.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/model.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/verifier.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/vengine_gen.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/commontypes.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/recompiler.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/api.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/cparser.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/lock.py -> build/lib.linux-x86_64-3.5/cffi
copying cffi/_cffi_include.h -> build/lib.linux-x86_64-3.5/cffi
copying cffi/parse_c_type.h -> build/lib.linux-x86_64-3.5/cffi
copying cffi/_embedding.h -> build/lib.linux-x86_64-3.5/cffi
running build_ext
building '_cffi_backend' extension
creating build/temp.linux-x86_64-3.5
creating build/temp.linux-x86_64-3.5/c
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DUSE__THREAD -DHAVE_SYNC_SYNCHRONIZE -I/usr/include/ffi -I/usr/include/libffi -I/nix/store/slfs2vp3xx7870ysiyqq6yv9vsbisr8y-python3-3.5.4/include/python3.5m -c c/_cffi_backend.c -o build/temp.linux-x86_64-3.5/c/_cffi_backend.o
gcc -pthread -shared build/temp.linux-x86_64-3.5/c/_cffi_backend.o -L/nix/store/slfs2vp3xx7870ysiyqq6yv9vsbisr8y-python3-3.5.4/lib -lffi -lpython3.5m -o build/lib.linux-x86_64-3.5/_cffi_backend.cpython-35m-x86_64-linux-gnu.so
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
copying build/lib.linux-x86_64-3.5/_cffi_backend.cpython-35m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/vengine_cpy.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/ffiplatform.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/backend_ctypes.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/_cffi_include.h -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/_embedding.h -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/__init__.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/setuptools_ext.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/cffi_opcode.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/parse_c_type.h -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/error.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/model.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/verifier.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/vengine_gen.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/commontypes.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/recompiler.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/api.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/cparser.py -> build/bdist.linux-x86_64/wheel/cffi
copying build/lib.linux-x86_64-3.5/cffi/lock.py -> build/bdist.linux-x86_64/wheel/cffi
running install_egg_info
running egg_info
writing cffi.egg-info/PKG-INFO
writing entry points to cffi.egg-info/entry_points.txt
writing dependency_links to cffi.egg-info/dependency_links.txt
writing requirements to cffi.egg-info/requires.txt
writing top-level names to cffi.egg-info/top_level.txt
reading manifest file 'cffi.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'cffi.egg-info/SOURCES.txt'
Copying cffi.egg-info to build/bdist.linux-x86_64/wheel/cffi-1.10.0-py3.5.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/cffi-1.10.0.dist-info/WHEEL
installing
/tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/dist /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0
Processing ./cffi-1.10.0-cp35-cp35m-linux_x86_64.whl
Requirement already satisfied: pycparser in /nix/store/z6dazmm8kpg331p6nkqv4qchwhn7qiq3-python3.5-pycparser-2.14/lib/python3.5/site-packages (from cffi==1.10.0)
Installing collected packages: cffi
Successfully installed cffi-1.10.0
/tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0
shrinking /nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so
stripping (with flags -S) in /nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib 
patching script interpreter paths in /nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0
checking for references to /tmp/nix-build-python3.5-cffi-1.10.0.drv-0 in /nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0...
running install tests
============================= test session starts ==============================
platform linux -- Python 3.5.4, pytest-3.2.1, py-1.4.34, pluggy-0.4.0
rootdir: /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0, inifile:
collected 1927 items

c/test_c.py .........s................................................................................................................................s.......................s..........................................
testing/cffi0/test_cdata.py .
testing/cffi0/test_ctypes.py ..................s...............s.s.s.......s.........................sssssss..s..s.........................................sssssssss
testing/cffi0/test_ffi_backend.py ...................................................................................s...s......................................................FFFsFFs...........F.....FF.ssFF...........s.s...s...............
testing/cffi0/test_function.py FFFsFFs...........Fs..ssFFsssFF
testing/cffi0/test_model.py .............
testing/cffi0/test_ownlib.py ..ss...s
testing/cffi0/test_parsing.py F......FFF...........s........
testing/cffi0/test_platform.py ....
testing/cffi0/test_unicode_literals.py .........F..
testing/cffi0/test_verify.py ..............................s.................................................................................................................s...s............
testing/cffi0/test_verify2.py ..............................s.................................................................................................................s...s............
testing/cffi0/test_version.py ......
testing/cffi0/test_vgen.py ..............................s.................................................................................................................s...s............
testing/cffi0/test_vgen2.py ..............................s.................................................................................................................s...s............
testing/cffi0/test_zdistutils.py ......................................
testing/cffi0/test_zintegration.py sssssss.
testing/cffi1/test_cffi_binary.py .
testing/cffi1/test_commontypes.py ...
testing/cffi1/test_dlopen.py ...............
testing/cffi1/test_dlopen_unicode_literals.py ...............
testing/cffi1/test_ffi_obj.py .............................s.............
testing/cffi1/test_new_ffi_1.py .................................................................................s...s..................................
testing/cffi1/test_parse_c_type.py ..................
testing/cffi1/test_re_python.py ..................
testing/cffi1/test_realize_c_type.py .........
testing/cffi1/test_recompiler.py .................................................................s....................................................................s...........
testing/cffi1/test_unicode_literals.py .......
testing/cffi1/test_verify1.py .............................s..........................................................................s.....xxx....x......................s...s....s...s
testing/cffi1/test_zdist.py .......................
testing/embedding/test_basic.py ...
testing/embedding/test_performance.py .....
testing/embedding/test_recursive.py .
testing/embedding/test_thread.py ....
testing/embedding/test_tlocal.py .

=================================== FAILURES ===================================
_______________________________ TestFFI.test_sin _______________________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff1a94588>

    def test_sin(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                double sin(double x);
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:30: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
______________________________ TestFFI.test_sinf _______________________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff1f9de48>

    def test_sinf(self):
        if sys.platform == 'win32':
            py.test.skip("no sinf found in the Windows stdlib")
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                float sinf(float x);
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:41: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
_______________________ TestFFI.test_sin_no_return_value _______________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff1186e80>

    def test_sin_no_return_value(self):
        # check that 'void'-returning functions work too
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                void sin(double x);
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:53: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
__________________________ TestFFI.test_dlopen_flags ___________________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff1b02c88>

    def test_dlopen_flags(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                double cos(double x);
            """)
>       m = ffi.dlopen(lib_m, ffi.RTLD_LAZY | ffi.RTLD_LOCAL)

testing/cffi0/test_function.py:78: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 1

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
_________________________ TestFFI.test_dlopen_constant _________________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff1b02e48>

    def test_dlopen_constant(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                #define FOOBAR 42
                static const float baz = 42.5;   /* not visible */
                double sin(double x);
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:89: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
________________________ TestFFI.test_function_typedef _________________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff18be710>

    def test_function_typedef(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                typedef double func_t(double);
                func_t sin;
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:289: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
________________________ TestFFI.test_missing_function _________________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff1afef28>

    def test_missing_function(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                int nonexistent();
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:352: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
________________________ TestFFI.test_wraps_from_stdlib ________________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff16ce7f0>

    def test_wraps_from_stdlib(self):
        import functools
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                double sin(double x);
            """)
        def my_decorator(f):
            @functools.wraps(f)
            def wrapper(*args):
                return f(*args) + 100
            return wrapper
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:366: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
_____________________ TestFFI.test_stdcall_only_on_windows _____________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff17174a8>

    def test_stdcall_only_on_windows(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("double __stdcall sin(double x);")     # stdcall ignored
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:466: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
________________________ TestFFI.test_dir_on_dlopen_lib ________________________

self = <testing.cffi0.test_ffi_backend.TestFFI object at 0x7ffff1717c18>

    def test_dir_on_dlopen_lib(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                typedef enum { MYE1, MYE2 } myenum_t;
                double myfunc(double);
                double myvar;
                const double myconst;
                #define MYFOO 42
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:484: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
____________________________ TestFunction.test_sin _____________________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff1ae6a20>

    def test_sin(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                double sin(double x);
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:30: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff1ae6b38>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
____________________________ TestFunction.test_sinf ____________________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff1df7eb8>

    def test_sinf(self):
        if sys.platform == 'win32':
            py.test.skip("no sinf found in the Windows stdlib")
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                float sinf(float x);
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:41: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff1df72e8>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
____________________ TestFunction.test_sin_no_return_value _____________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff1afe080>

    def test_sin_no_return_value(self):
        # check that 'void'-returning functions work too
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                void sin(double x);
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:53: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff1afefd0>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
________________________ TestFunction.test_dlopen_flags ________________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff1b01cf8>

    def test_dlopen_flags(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                double cos(double x);
            """)
>       m = ffi.dlopen(lib_m, ffi.RTLD_LAZY | ffi.RTLD_LOCAL)

testing/cffi0/test_function.py:78: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff11b5f60>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
______________________ TestFunction.test_dlopen_constant _______________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff0e7f358>

    def test_dlopen_constant(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                #define FOOBAR 42
                static const float baz = 42.5;   /* not visible */
                double sin(double x);
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:89: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff1df7da0>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
______________________ TestFunction.test_function_typedef ______________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff16dccf8>

    def test_function_typedef(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                typedef double func_t(double);
                func_t sin;
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:289: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff1b16438>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
______________________ TestFunction.test_missing_function ______________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff1229f28>

    def test_missing_function(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                int nonexistent();
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:352: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff1b1dbe0>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
_____________________ TestFunction.test_wraps_from_stdlib ______________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff1713748>

    def test_wraps_from_stdlib(self):
        import functools
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                double sin(double x);
            """)
        def my_decorator(f):
            @functools.wraps(f)
            def wrapper(*args):
                return f(*args) + 100
            return wrapper
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:366: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff1713b38>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
__________________ TestFunction.test_stdcall_only_on_windows ___________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff1e07588>

    def test_stdcall_only_on_windows(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("double __stdcall sin(double x);")     # stdcall ignored
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:466: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff1e07d30>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
_____________________ TestFunction.test_dir_on_dlopen_lib ______________________

self = <testing.cffi0.test_function.TestFunction object at 0x7ffff1de04a8>

    def test_dir_on_dlopen_lib(self):
        ffi = FFI(backend=self.Backend())
        ffi.cdef("""
                typedef enum { MYE1, MYE2 } myenum_t;
                double myfunc(double);
                double myvar;
                const double myconst;
                #define MYFOO 42
            """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_function.py:484: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <cffi.backend_ctypes.CTypesBackend object at 0x7ffff1de06d8>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
_________________________________ test_simple __________________________________

    def test_simple():
        ffi = FFI(backend=FakeBackend())
        ffi.cdef("double sin(double x);")
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_parsing.py:85: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <testing.cffi0.test_parsing.FakeBackend object at 0x7ffff1e0d898>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
_____________________________ test_remove_comments _____________________________

    def test_remove_comments():
        ffi = FFI(backend=FakeBackend())
        ffi.cdef("""
            double /*comment here*/ sin   // blah blah
            /* multi-
               line-
               //comment */  (
            // foo
            double // bar      /* <- ignored, because it's in a comment itself
            x, double/*several*//*comment*/y) /*on the same line*/
            ;
        """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_parsing.py:159: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <testing.cffi0.test_parsing.FakeBackend object at 0x7ffff1e0d400>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
____________________ test_remove_line_continuation_comments ____________________

    def test_remove_line_continuation_comments():
        ffi = FFI(backend=FakeBackend())
        ffi.cdef("""
            double // blah \\
                      more comments
            x(void);
            double // blah\\\\
            y(void);
            double // blah\\ \
                      etc
            z(void);
        """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_parsing.py:176: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <testing.cffi0.test_parsing.FakeBackend object at 0x7ffff16c68d0>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
______________________ test_line_continuation_in_defines _______________________

    def test_line_continuation_in_defines():
        ffi = FFI(backend=FakeBackend())
        ffi.cdef("""
            #define ABC\\
                42
            #define BCD   \\
                43
        """)
>       m = ffi.dlopen(lib_m)

testing/cffi0/test_parsing.py:189: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <testing.cffi0.test_parsing.FakeBackend object at 0x7ffff13b3860>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
_________________________________ test_dlopen __________________________________

    def test_dlopen():
        ffi = FFI()
        ffi.cdef("double sin(double x);")
>       m = ffi.dlopen(lib_m)                           # unicode literal

testing/cffi0/test_unicode_literals.py:65: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
cffi/api.py:140: in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
cffi/api.py:786: in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

backend = <module '_cffi_backend' from '/nix/store/azab81r2q57y4ml0v4cfzyqycjwy1q2s-python3.5-cffi-1.10.0/lib/python3.5/site-packages/_cffi_backend.cpython-35m-x86_64-linux-gnu.so'>
name = 'm', flags = 0

    def _load_backend_lib(backend, name, flags):
        import os
        if name is None:
            if sys.platform != "win32":
                return backend.load_library(None, flags)
            name = "c"    # Windows: load_library(None) fails, but this works
                          # (backward compatibility hack only)
        first_error = None
        if '.' in name or '/' in name or os.sep in name:
            try:
                return backend.load_library(name, flags)
            except OSError as e:
                first_error = e
        import ctypes.util
        path = ctypes.util.find_library(name)
        if path is None:
            msg = ("ctypes.util.find_library() did not manage "
                   "to locate a library called %r" % (name,))
            if first_error is not None:
                msg = "%s.  Additionally, %s" % (first_error, msg)
>           raise OSError(msg)
E           OSError: ctypes.util.find_library() did not manage to locate a library called 'm'

cffi/api.py:781: OSError
=============================== warnings summary ===============================
c/test_c.py::test_cast_with_functionptr
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/c/test_c.py:2049: UserWarning: implicit cast from 'char *' to a different pointer type: will be forbidden in the future (check that the types are as you expect; use an explicit ffi.cast() if they are correct)
    newp(BStructPtr, [cast(BCharP, 0)])

testing/cffi0/test_verify.py::test_bogus_ptr
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8fe81888x40a944e6' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify.py::test_nonfull_enum
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x18f638bbx173fc73' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify.py::test_keepalive_ffi
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x62eb88cfx6235f254' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify.py::test_verify_dlopen_flags
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x36658a9cx65137eda' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_module_type
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x54133bc3x84a2ed64' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_simple_case
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb2b7a33bxc62e3132' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_Wconversion_unsigned
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb3edd488x5779d8d7' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_Wconversion_integer
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x42662588xdc74483a' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_Wconversion_floating
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xd61e5c50xe756c5c4' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_Wconversion_float2int
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x264b9b52x407a3e01' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_Wconversion_double2int
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xe78182b3x37e13f36' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_rounding_1
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x657bbbccx7ee40f3c' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_rounding_2
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8453a831x10a48175' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_strlen_exact
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x5dc78e68x38478537' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_strlen_approximate
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x5993273ax9271a32a' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_return_approximate
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa9f6d17ex914917fb' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9e60b832xee12fbb6' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xe438231x7ea947a1' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa4d8d934xb7c83ca0' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_strlen_array_of_char
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xea0b2455xddb789aa' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_longdouble
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3b36b8bfx6225e41e' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_longdouble_precision
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xf57057dex7c8642f2' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_all_integer_and_float_types
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb0e42fc1x5cb70927' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_var_signed_integer_types
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xbf4c3a2fxcbde6e1b' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_var_unsigned_integer_types
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xaee2bc89xcbfda809' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_fn_signed_integer_types
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x87381e37x200ca839' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_fn_unsigned_integer_types
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xc18246edx3bd8116' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_char_type
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa72b507dxa1babfcd' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_wchar_type
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xf09f1bb2xf2a730a9' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_no_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xd6a908a1x820bdd8' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_two_arguments
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xaca6043cx50512cb4' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_macro
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3d8b7b0dx8da592eb' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ptr
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8fe81888x40a944e6' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_bogus_ptr
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8fe81888x40a944e6' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_nondecl_struct
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x12749e63xbe679ed9' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_full_struct
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3a3a3010x6d2a27ec' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x698cf332xde6e4b0b' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xdad9bb7dxda832bb9' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x854fa587x2815f9f9' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xbe760451x4f813891' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_nonfull_struct
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x642c6cadx8158e666' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_nonfull_alignment
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x1c712a0x7d40f28f' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_bad_sized_integer
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xf3be62daxafd2e916' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3179bac9x1bf46bf9' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x757edce9x1d62cd21' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xdf73a3b9x18bf3895' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x351c9bc7xefe6d054' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x714d838bx9793a0bc' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x354ae5abx1f9d6cfc' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9f479afbxd394c69c' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x77399cbax1ba9f447' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8502a798xd5b6a7c1' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xc105c1b8x5db86b81' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x6b08bee8x91b1c1e1' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3fd992dex7879c17d' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xe6d292a2x9d56a9a5' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa2d5f482x155865e5' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8d88bd2xd951cf85' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_bad_sized_float
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xd1f9f3fax82d79749' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x128f846xaa7dca0d' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xeab54137x9a087ddd' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_signedness_ignored
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xaf9f07dex670df08e' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xf2012471x212311af' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_array_field
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3e91de0axc21be725' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_array_no_length
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3936c53ax4212bd93' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_array_guess_length
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xc6c1d299xe3031619' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_array_c99_1
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x18f25f43xe42b0de8' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_array_c99_2
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xdbbff64axafbc3cfe' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_ptr_to_array_field
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9689112ax536bc395' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_with_bitfield_exact
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x99eac62fx2e0e2c12' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_with_bitfield_enum
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x4b80b4e3xe6881e82' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_global_constants
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x490311e1x5342fb65' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_global_const_int_size
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xfcbb192dx6cbd35c0' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x95c172d9x45fcb0d2' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xaa4bc2a5xf7e1c540' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8826e41dx40660650' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8826e41dxbc0f55b7' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x62783da6x1bfc26e8' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9e116e41x1bfc26e8' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa8592c13xf0e5cc82' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x2d6b3ee7xf0e5cc82' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xc0f9744dx6679a844' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xe1ef5dc0x9e5b0795' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x4140b64x814a38b1' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_global_constants_non_int
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xd60bfd73x82f631ee' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_nonfull_enum
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x18f638bbx173fc73' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_full_enum
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xcf8766b1xc361b8d0' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xfe67137bxcc152f9f' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_enum_usage
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb64369c4xe1d78349' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_anonymous_enum
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa2df9bb3x430a087a' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_nonfull_anonymous_enum
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xf860a2f3x6fcfa30d' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_nonfull_enum_syntax2
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa59b162dx7a449b1f' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb9c1bc25x999935b0' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x7d91752cx910ee9b3' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_get_set_errno
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xf46932a5xe8049f93' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_define_int
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xdd5d21c9x16dd2989' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_access_variable
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xbff8b9c4x6fbef711' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_access_address_of_variable
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8a6fc49fxaa982f2e' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_access_array_variable
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x2e193a14x9995744b' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_access_array_variable_length_hidden
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xe1340c0ax3d44b026' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_access_struct_variable
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xaa230df7x84d3ac89' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_access_callback
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x2b72cfc7x6a9fc678' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_access_callback_function_typedef
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x5de4f64exa2d96975' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_call_with_struct_ptr
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3ebf2306x7a526475' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_unknown_type
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x95291264xd6c45eea' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_unknown_type_2
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x4c4541b5x60f92b86' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_unknown_type_3
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x92368c8x7026b628' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_varargs
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xc1f72641xca4e5e11' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_varargs_struct
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb05f3ef0x6efea2e0' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_autofilled_struct_as_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x2b18143xe0cf389c' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_autofilled_struct_as_argument_dynamic
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb4853326x7b995f9a' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_func_returns_struct
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x264b5f2x2710652e' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_func_as_funcptr
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xc3f19b23xffa45572' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_funcptr_as_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xf24f6d09x751be2ee' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_func_as_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8dbf275fxb22737f0' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_array_as_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x2e1889a5x15858f9c' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_enum_as_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x65c46196x8e5d26ae' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_enum_as_function_result
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xfe3e5ba2xfdcc9e68' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_enum_values
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x532bfc73xbe1b74e1' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_typedef_complete_enum
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x7defbf4axe4f1cfa9' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_typedef_incomplete_enum
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x64d2d8f1x9c487e77' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_typedef_enum_as_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x6fbeef15x41b44eae' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_typedef_enum_as_function_result
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xde3803bbx95c4b2a' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_function_typedef
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xe92550dxff3a7962' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_opaque_integer_as_function_result
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa7c65ebbx404ecdde' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_return_partial_struct
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8c703c68x2f82d1a2' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_take_and_return_partial_structs
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x10bd35afxf5262905' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_dont_check_unnamable_fields
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xaeccf750xae06648f' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_nested_anonymous_struct_exact
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8ede7309x750ec004' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_nested_anonymous_struct_exact_error
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x92de450cx5f94bebd' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_nested_anonymous_struct_inexact_1
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb48a0662xad6ad5d6' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_nested_anonymous_struct_inexact_2
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xc76feabax861d01a8' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_union
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x4ba63911x4fc79676' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_union_partial
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x77127995x7a8d8447' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_union_with_partial_struct
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xfa2c2e34x6d231ed2' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_union_partial_2
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x633197a3xa11e346b' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_union_with_partial_struct_2
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb4e0a994x31086e20' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ffi_struct_packed
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x81eeaef5x8b8593da' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_relative_to
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9c85388ax5fc98e1b' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_bug1
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x74ebbaaxc08d7f5a' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_bool
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x4486091bxc3fe893e' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_bool_on_long_double
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xd0b64a40x6678a156' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_cannot_pass_float
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x4087c805xffbca8da' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9bfdc276x8b53330b' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9263be1xacf08f7a' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xee4fb7aax8ca5b001' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa5a13a0bx991e6d6' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xff0b952exdd763729' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xdd1f56adxf5408d8a' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xe7db008dx6bf6bb06' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xf6bebf40x1b74869e' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xd7c103fbx81b0dea' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_addressof
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3efaad9bxd06ef6e5' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_keepalive_lib
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x62eb88cfx6235f254' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_keepalive_ffi
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x62eb88cfx6235f254' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_FILE_stored_in_stdout
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8bbf88e4xe18a7755' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_FILE_stored_explicitly
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x5125ac0bxe355e810' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_global_array_with_missing_length
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x2924c0a1xb28ef9b7' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_global_array_with_dotdotdot_length
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x5195936exc287e4b7' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_struct_containing_struct
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x68845b54x6b5767ed' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa048deaxea375673' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_include
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x33d17333x704442a6' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xbd47e8c0xaeed1629' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_include_enum
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x405ecc2fx3f9d2311' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x556c8290x271ef3d2' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_named_pointer_as_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x634b05abx51d03f51' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_enum_size
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9325a86cx93a3db94' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x6f633971x3749f7ac' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xe71b6626x9249f4aa' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3e1ae991xf4922b4b' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xd963a701x606bdbfe' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x1f6f3ad0x663f2238' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xf9f93030x3a4753ac' might overwrite older definitions
    % (self.verifier.get_module_name()))
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x37add480xea621af1' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_string_to_voidp_arg
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x8374f480xdf68ffaa' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_callback_indirection
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xe5f13b09x402c1778' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_floatstar_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x38af6449xfa9581dc' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_charstar_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x562f31aex193e94a' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_passing_string_or_NULL
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xdf8ca0b9x2f04c8c3' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_typeof_function
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9435f4cx18b3804a' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_call_with_voidstar_arg
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x2543196x13a97219' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_dir
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x7a18b2cexb9c9905b' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_typeof_func_with_struct_argument
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xed4bf931x4b81aa8' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_bug_const_char_ptr_array_1
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa64e1a0axce5f80ef' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_bug_const_char_ptr_array_2
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xd9399011xc9978150' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_various_calls_direct
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x6580ba87x821955ff' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_various_calls_libffi
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xab149e3ex26172808' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_ptr_to_opaque
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x96707c7ax1bb0fc74' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_errno_working_even_with_pypys_jit
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x72353d27x47d772de' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_verify_dlopen_flags
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x36658a9cx65137eda' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_verify_extra_arguments
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xafd15a70xaf649e62' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_use_local_dir
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting 'test_use_local_dir' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_define_known_value
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xd61f7b9dx3456ee0b' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_static_const_int_known_value
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x40399af0xa6e7e8d2' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_const_struct_global
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x5b65e3c2x65e65f2f' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_const_fields
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x7fefb2bcxd5123ed5' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_win32_calling_convention_0
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xa009dc6ex3e1ba98b' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_win32_calling_convention_1
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__xb6e4af7dxffee8652' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_win32_calling_convention_2
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x3873e32cx822b539f' might overwrite older definitions
    % (self.verifier.get_module_name()))

testing/cffi0/test_verify2.py::test_win32_calling_convention_3
  /tmp/nix-build-python3.5-cffi-1.10.0.drv-0/cffi-1.10.0/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9ccb4dfax2de1b2d5' might overwrite older definitions
    % (self.verifier.get_module_name()))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
 25 failed, 1821 passed, 77 skipped, 4 xfailed, 201 warnings in 287.68 seconds =
builder for ‘/nix/store/n247xn2pfnklpf9wgdwg99yg3icka3i0-python3.5-cffi-1.10.0.drv’ failed with exit code 1
error: build of ‘/nix/store/n247xn2pfnklpf9wgdwg99yg3icka3i0-python3.5-cffi-1.10.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29203
