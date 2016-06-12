From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib - TkAgg backend not available
Date: Sun, 12 Jun 2016 10:35:52 +0000
Message-ID: <15993.c225425502@nixpkgs.nixlore.dev>
In-Reply-To: <15993@nixpkgs.nixlore.dev>
References: <15993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15993#issuecomment-225425502
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an attempt to build matplotlib against tcl/tk with the following patch:

```
 pkgs/development/python-modules/matplotlib/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index c60ee54..a78b32b 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -4,12 +4,21 @@
 , enableGhostscript ? false, ghostscript ? null, gtk3
 , enableGtk2 ? false, pygtk ? null, gobjectIntrospection
 , enableGtk3 ? false, cairo
+, tcl ? null, tk ? null, tkinter ? null, libX11 ? null
 , Cocoa, Foundation, CoreData, cf-private, libobjc, libcxx
 }:

 assert enableGhostscript -> ghostscript != null;
 assert enableGtk2 -> pygtk != null;

+let
+  withTk = (tcl != null)
+        && (tk != null)
+        && (tkinter != null)
+        && (libX11 != null)
+         ;
+in
+
 buildPythonPackage rec {
   name = "matplotlib-${version}";
   version = "1.5.1";
@@ -33,7 +42,8 @@ buildPythonPackage rec {
       libpng pkgconfig mock pytz  
     ]
     ++ stdenv.lib.optional enableGtk2 pygtk
-    ++ stdenv.lib.optionals enableGtk3 [ cairo pycairo gtk3 gobjectIntrospection pygobject3 ];
+    ++ stdenv.lib.optionals enableGtk3 [ cairo pycairo gtk3 gobjectIntrospection pygobject3 ]
+    ++ stdenv.lib.optionals withTk [ tcl tk tkinter libX11 ];

   patches = stdenv.lib.optionals stdenv.isDarwin [ ./darwin-stdenv.patch ];
```

Unfortunately, compilation fails with the following error message:

```
$ nix-build --pure -A pythonPackages.matplotlib
[...]
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPY_ARRAY_UNIQUE_SYMBOL=MPL_matplotlib_backends__tkagg_ARRAY_API -DNPY_NO_DEPRECATED_API=NPY_1_7_API_VERSION -I/nix/store/ag2r3vkbkjxndmv993aliqslc67gj5m0-python2.7-numpy-1.11.0/lib/python2.7/site-packages/numpy/core/include -I/usr/local/include -I/usr/include -I. -I/usr/local/include -I/usr/local/include -Iextern/agg24-svn/include -I/nix/store/adnbhcy51b4x19fmfci6h0qfy5sarwpr-python-2.7.11/include/python2.7 -c src/_tkagg.cpp -o build/temp.linux-x86_64-2.7/src/_tkagg.o
g++ -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/src/py_converters.o build/temp.linux-x86_64-2.7/src/_tkagg.o -L/usr/local/lib -L/usr/local/lib64 -L/usr/lib -L/usr/lib64 -L/usr/local/lib -L/usr/local/lib -L/nix/store/adnbhcy51b4x19fmfci6h0qfy5sarwpr-python-2.7.11/lib -ltcl -ltk -lpython2.7 -o build/lib.linux-x86_64-2.7/matplotlib/backends/_tkagg.so
/nix/store/s0kpgl8a101lkymj599f5a04s4wflf5s-binutils-2.26-dev/bin/ld: cannot find -ltcl
/nix/store/s0kpgl8a101lkymj599f5a04s4wflf5s-binutils-2.26-dev/bin/ld: cannot find -ltk
collect2: error: ld returned 1 exit status
error: command 'g++' failed with exit status 1
builder for ‘/nix/store/scfk45k4w5qmrd2vccavz6f1p5nb1kkx-python2.7-matplotlib-1.5.1.drv’ failed with exit code 1
error: build of ‘/nix/store/scfk45k4w5qmrd2vccavz6f1p5nb1kkx-python2.7-matplotlib-1.5.1.drv’ failed
```

The linker cannot find the tcl/tk libraries. The linker flags are quite off: They include `-L/usr/local/lib` and the like. This must be due to matplotlib's own build script, as no such flags are set in my bash environment and `nix-build` is executed with the `--pure` flag anyway.
