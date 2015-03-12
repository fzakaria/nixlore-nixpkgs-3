From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: numpy with openblas doesn't seem to actually use openblas
Date: Thu, 12 Mar 2015 14:28:25 +0000
Message-ID: <6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6772
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is related to #6381.

cc: @peti @olavks @ttuegel

I just tried the openblas version of the numpy package. Either I'm doing something wrong or this doesn't actually activate openblas. I built numpy from the current master branch and get the following report on the numpy configuration:
``` python
>>> import numpy as np
>>> np.__config__.show()
lapack_info:
  NOT AVAILABLE
lapack_opt_info:
  NOT AVAILABLE
blas_info:
  NOT AVAILABLE
atlas_threads_info:
  NOT AVAILABLE
blas_src_info:
  NOT AVAILABLE
atlas_blas_info:
  NOT AVAILABLE
lapack_src_info:
  NOT AVAILABLE
openblas_info:
  NOT AVAILABLE
atlas_blas_threads_info:
  NOT AVAILABLE
blas_mkl_info:
  NOT AVAILABLE
blas_opt_info:
  NOT AVAILABLE
atlas_info:
  NOT AVAILABLE
lapack_mkl_info:
  NOT AVAILABLE
mkl_info:
  NOT AVAILABLE
>>> np.version.version
'1.8.2'
```
and
```
$ ldd /nix/store/pvp2iqfs46msrvs4s56cv4n913bx92ms-python2.7-numpy-1.8.2/lib/python2.7/site-packages/numpy/linalg/lapack_lite.so
        linux-vdso.so.1 (0x00007ffff67fe000)
        libgcc_s.so.1 => /nix/store/7yvf54nxwmaslcgyqfghqsqr1dwmr8ld-glibc-2.20/lib/libgcc_s.so.1 (0x00007fd24aa76000)
        libpython2.7.so.1.0 => /nix/store/5aq9sjd0g4frmpqni0a6zykzkcnzc3al-python-2.7.9/lib/libpython2.7.so.1.0 (0x00007fd24a66e000)
        libpthread.so.0 => /nix/store/7yvf54nxwmaslcgyqfghqsqr1dwmr8ld-glibc-2.20/lib/libpthread.so.0 (0x00007fd24a451000)
        libc.so.6 => /nix/store/7yvf54nxwmaslcgyqfghqsqr1dwmr8ld-glibc-2.20/lib/libc.so.6 (0x00007fd24a0b4000)
        libdl.so.2 => /nix/store/7yvf54nxwmaslcgyqfghqsqr1dwmr8ld-glibc-2.20/lib/libdl.so.2 (0x00007fd249eb0000)
        libutil.so.1 => /nix/store/7yvf54nxwmaslcgyqfghqsqr1dwmr8ld-glibc-2.20/lib/libutil.so.1 (0x00007fd249cac000)
        libm.so.6 => /nix/store/7yvf54nxwmaslcgyqfghqsqr1dwmr8ld-glibc-2.20/lib/libm.so.6 (0x00007fd2499a9000)
        /nix/store/7yvf54nxwmaslcgyqfghqsqr1dwmr8ld-glibc-2.20/lib64/ld-linux-x86-64.so.2 (0x00007fd24b0a3000)
```
I.e., it's not actually using any blas/lapack library.

---

According to the [documentation](http://www.scipy.org/scipylib/building/linux.html), and [this blog post](https://leemendelowitz.github.io/blog/installing-numpy-with-openblas.html) numpy can be configured to use openblas by saving the following lines to `site.cfg`:
```
[openblas]
libraries = openblas
library_dirs = ${pkgs.openblas}/lib
include_dirs = ${pkgs.openblas}/include
```
(The `BLAS`, and `LAPACK` environment variables are not necessary in that case.)

Which results in:
``` python
>>> import numpy as np
>>> np.__config__.show()
lapack_opt_info:
    libraries = ['openblas', 'openblas']
    library_dirs = ['/nix/store/iihnm96k2d28wmf06rbhacpagdyb0hms-openblas-0.2.13/lib']
    language = f77
blas_opt_info:
    libraries = ['openblas', 'openblas']
    library_dirs = ['/nix/store/iihnm96k2d28wmf06rbhacpagdyb0hms-openblas-0.2.13/lib']
    language = f77
openblas_info:
    libraries = ['openblas', 'openblas']
    library_dirs = ['/nix/store/iihnm96k2d28wmf06rbhacpagdyb0hms-openblas-0.2.13/lib']
    language = f77
blas_mkl_info:
  NOT AVAILABLE
```
and
```
$ ldd /nix/store/v872lr2ds0ncw9r35rnia0nd1jm496d6-python2.7-numpy-1.8.2/lib/python2.7/site-packages/numpy/linalg/lapack_lite.so
        linux-vdso.so.1 (0x00007fff87fde000)
        libopenblas.so.0 => /nix/store/iihnm96k2d28wmf06rbhacpagdyb0hms-openblas-0.2.13/lib/libopenblas.so.0 (0x00007fb427dee000)
        libpython2.7.so.1.0 => /nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/libpython2.7.so.1.0 (0x00007fb4279e5000)
        libgfortran.so.3 => /nix/store/5pksr4hli52jvfznxw7g9fx8pmbz904p-gfortran-4.8.4/lib/libgfortran.so.3 (0x00007fb4276cd000)
        libm.so.6 => /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/libm.so.6 (0x00007fb4273ca000)
        libgcc_s.so.1 => /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/libgcc_s.so.1 (0x00007fb4271b3000)
        libquadmath.so.0 => /nix/store/5pksr4hli52jvfznxw7g9fx8pmbz904p-gfortran-4.8.4/lib/libquadmath.so.0 (0x00007fb426f78000)
        libc.so.6 => /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/libc.so.6 (0x00007fb426bdb000)
        libpthread.so.0 => /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/libpthread.so.0 (0x00007fb4269be000)
        libdl.so.2 => /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/libdl.so.2 (0x00007fb4267ba000)
        libutil.so.1 => /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/libutil.so.1 (0x00007fb4265b6000)
        /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib64/ld-linux-x86-64.so.2 (0x00007fb428ed1000)
```
I.e. numpy is indeed using openblas.

However, this introduces another issue. When I run the numpy test suite I get an illegal instruction in the dot-product test:
``` python
>>> np.test('full', verbose=10)
Running unit tests for numpy
NumPy version 1.8.2
NumPy is installed in /nix/store/v872lr2ds0ncw9r35rnia0nd1jm496d6-python2.7-numpy-1.8.2/lib/python2.7/site-packages/numpy
Python version 2.7.9 (default, Jan 01 1970, 00:00:01) [GCC 4.8.4]
nose version 1.3.4
# ...
test_blasdot.test_blasdot_used ... ok
test_blasdot.test_dot_2args ... Illegal instruction
```
In fact just trying to evaluate a dot product causes an illegal instruction:
``` python
>>> x = np.ones((2,3)); y = np.ones((3,4)); np.dot(x,y)
Illegal instruction
```
I tested this on nixos with chroot builds enabled in a nixops virtualbox deployment on x64_86, and with nix on an opensuse 13.1 host running on a physical corei5 machine. Same symptoms in both cases.

Have you experienced similar issues? Am I doing something wrong?

---

Patch for numpy openblas configuration:
```
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fbb4cc..85ce0c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6876,10 +6876,12 @@ let
     preConfigure = ''
       sed -i 's/-faltivec//' numpy/distutils/system_info.py
       sed -i '0,/from numpy.distutils.core/s//import setuptools;from numpy.distutils.core/' setup.py
-    '';
-
-    preBuild = ''
-      export BLAS=${pkgs.openblas} LAPACK=${pkgs.openblas}
+      cat >site.cfg <<EOF
+      [openblas]
+      libraries = openblas
+      library_dirs = ${pkgs.openblas}/lib
+      include_dirs = ${pkgs.openblas}/include
+      EOF
     '';

     setupPyBuildFlags = ["--fcompiler='gnu95'"];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6772
