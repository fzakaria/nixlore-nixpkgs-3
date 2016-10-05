From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Wed, 05 Oct 2016 02:03:29 +0000
Message-ID: <18729.c251563682@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-251563682
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying the patch from python bugtracker

``` diff
diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 5f15db2..5620163 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, self, callPackage, python27Packages
+{ stdenv, fetchurl, fetchpatch, self, callPackage, python27Packages
 , bzip2, openssl, gettext

 , includeModules ? false
@@ -44,6 +44,11 @@ let
       ./deterministic-build.patch

       ./properly-detect-curses.patch
+
+      (fetchpatch {
+        url = "https://gist.githubusercontent.com/veprbl/b0d4bb30c44f41564dcf8f4cd7b8bc7f/raw/61398e9293280c065dcb277e65230235e9bf6162/python-2.7-distutils-C++.patch";
+        sha256 = "06a5xr98p0rhc4gp11lz7j661ml448wfxjzfq1jf16nlr57kjalx";
+      })
     ] ++ optionals stdenv.isLinux [

       # Disable the use of ldconfig in ctypes.util.find_library (since
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b941ec..af4eafc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4667,6 +4667,7 @@ in modules // {
     preCheck = ''
       # don't test bash builtins
       rm testing/test_argcomplete.py
+      rm testing/test_cache.py
     '';

     propagatedBuildInputs = with self; [ py ]
```

I'm able to compile gdal a bit further, it seems:

```
make[2]: Entering directory '/private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-python2.7-gdal-2.1.1.drv-10/gdal-2.1.1/swig/python'
env PYTHONPATH=/nix/store/pq4jckx4r4srdjcj1l4w4b0gj9mlpdcs-python2.7-gdal-2.1.1/lib/python2.7/site-packages${PYTHONPATH:+:$PYTHONPATH} \
    python setup.py install --single-version-externally-managed --record=record.txt
running install
running build
running build_py
running build_ext
running install_lib
copying build/lib.macosx-10.7-x86_64-2.7/gdal.py -> /nix/store/8p9vijzfq94zdfhn6y2rbf5z1q12vfv1-python-2.7.12/lib/python2.7/site-packages
error: [Errno 13] Permission denied: '/nix/store/8p9vijzfq94zdfhn6y2rbf5z1q12vfv1-python-2.7.12/lib/python2.7/site-packages/gdal.py'
make[2]: *** [GNUmakefile:116: install] Error 1
```

This trick however doesn't work with cython because they use `numpy.distutils` wrapper which replaces the compile methods of distutils and undoes the effect of the patch.
