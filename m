From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Sat, 15 Oct 2016 21:08:55 +0000
Message-ID: <18729.c254011243@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-254011243
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a patch for numpy.distutils
``` diff
diff --git a/pkgs/development/python-modules/numpy-distutils.patch b/pkgs/development/python-modules/numpy-distutils.patch
new file mode 100644
index 0000000..4b2d5c6
--- /dev/null
+++ b/pkgs/development/python-modules/numpy-distutils.patch
@@ -0,0 +1,23 @@
+diff --git a/numpy/distutils/unixccompiler.py b/numpy/distutils/unixccompiler.py
+index a92ccd3..9630e91 100644
+--- a/numpy/distutils/unixccompiler.py
++++ b/numpy/distutils/unixccompiler.py
+@@ -43,10 +43,15 @@ def UnixCCompiler__compile(self, obj, src, ext, cc_args, extra_postargs, pp_opts
+         if opt not in llink_s:
+             self.linker_so = llink_s.split() + opt.split()
+ 
+-    display = '%s: %s' % (os.path.basename(self.compiler_so[0]), src)
+     try:
+-        self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
+-                   extra_postargs, display = display)
++        if self.detect_language(src) == 'c++':
++            display = '%s: %s' % (os.path.basename(self.compiler_so_cxx[0]), src)
++            self.spawn(self.compiler_so_cxx + cc_args + [src, '-o', obj] +
++                       extra_postargs, display = display)
++        else:
++            display = '%s: %s' % (os.path.basename(self.compiler_so[0]), src)
++            self.spawn(self.compiler_so + cc_args + [src, '-o', obj] +
++                       extra_postargs, display = display)
+     except DistutilsExecError:
+         msg = str(get_exception())
+         raise CompileError(msg)
diff --git a/pkgs/development/python-modules/numpy.nix b/pkgs/development/python-modules/numpy.nix
index 141c8b1..4f0607c 100644
--- a/pkgs/development/python-modules/numpy.nix
+++ b/pkgs/development/python-modules/numpy.nix
@@ -12,6 +12,8 @@ in buildPythonPackage (args // rec {
   buildInputs = args.buildInputs or [ gfortran nose ];
   propagatedBuildInputs = args.propagatedBuildInputs or [ passthru.blas ];

+  patches = [ ./numpy-distutils.patch ];
+
   preConfigure = ''
     sed -i 's/-faltivec//' numpy/distutils/system_info.py
   '';
```
This now get's cython tests to do compilation with c++ compiler. However they still won't compile because of minor incompatibilities with libc++ like:
```
cpdef_extern_func.cpp:1490:25: error: no matching function for call to '__Pyx_CFunc_const__char______const__char________int___to_py'
    PyObject* wrapped = __Pyx_CFunc_const__char______const__char________int___to_py(strchr);
                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
cpdef_extern_func.cpp:1046:18: note: candidate function not viable: no known conversion from 'char *(const char *, int)' to 'const char *(*)(const char *, int)' for 1st argument
static PyObject *__Pyx_CFunc_const__char______const__char________int___to_py(char const *(*__pyx_v_f)(char const *, int)) {
                 ^
1 error generated.
```
and
```
/nix/store/whllp6cnn5954jzhmdbigzfl68jyajki-libc++-3.7.1/include/c++/v1/algorithm:4041:5: error: no matching function for call to '__sort'
    __sort<_Comp_ref>(__first, __last, __comp);
    ^~~~~~~~~~~~~~~~~
libcpp_algo.cpp:1255:10: note: in instantiation of function template specialization 'std::__1::sort<std::__1::__wrap_iter<int *>, bool (int, int)>' requested here
    std::sort<std::vector<int> ::iterator,bool (int, int)>(__pyx_v_v.begin(), __pyx_v_v.end(), __pyx_f_11libcpp_algo_greater);
         ^
/nix/store/whllp6cnn5954jzhmdbigzfl68jyajki-libc++-3.7.1/include/c++/v1/algorithm:3838:1: note: candidate function [with _Compare = bool (&)(int, int), _RandomAccessIterator = std::__1::__wrap_iter<int *>] not viable: no known conversion from 'bool (*)(int, int)' to 'bool (&)(int, int)' for 3rd argument; dereference the argument with *
__sort(_RandomAccessIterator __first, _RandomAccessIterator __last, _Compare __comp)
^
```
Even if we teach cython testsuite about intricacies of the relevant libc++ types, this will not fix all the .pyx code that might exist in the wilderness. But there still will be a big big chunk of C and C++ code that doesn't depend too much on stdlibc++ types and that should work fine.
