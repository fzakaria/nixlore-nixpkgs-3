From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paraview needs numpy for Python Calculator filter
Date: Mon, 19 Mar 2018 15:12:20 +0000
Message-ID: <37118.c374247187@nixpkgs.nixlore.dev>
In-Reply-To: <37118@nixpkgs.nixlore.dev>
References: <37118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37118#issuecomment-374247187
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably need a bit of help here; I tried to fix it in the following way:
```
diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
index 42b69e24926..e9f833d757f 100644
--- a/pkgs/applications/graphics/paraview/default.nix
+++ b/pkgs/applications/graphics/paraview/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib
   '';
 
+  pythonWithNumpy = python.withPackages (ps: with ps; [ numpy ]);
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
@@ -38,7 +40,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    python
+    pythonWithNumpy
     libGLU_combined
     libXt
     qtbase
```
But at runtime, numpy is still not found (paste from the Python Shell inside Paraview):
```
Python 2.7.14 (default, Sep 16 2017, 17:49:51) 
[GCC 7.3.0] on linux2
>>> from paraview.simple import *
>>> import numpy
Traceback (most recent call last):
  File "<console>", line 1, in <module>
ImportError: No module named numpy
>>> sys.path
['/nix/store/xs5hdy1l9dilg30ls3msdz49pyhhid2k-paraview-5.4.1/lib/paraview-5.4/site-packages/vtk', '/nix/store/xs5hdy1l9dilg30ls3msdz49pyhhid2k-paraview-5.4.1/lib/paraview-5.4/site-packages', '/nix/store/xs5hdy1l9dilg30ls3msdz49pyhhid2k-paraview-5.4.1/lib/paraview-5.4', '/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python27.zip', '/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7', '/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/plat-linux2', '/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/lib-tk', '/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/lib-old', '/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/lib-dynload', '/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/site-packages']
```
The paths `sys.path` are not what I expected: `/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/site-packages`, but numpy is installed in the `-env` python path: `/nix/store/8z84948qcvmrfk29jl4bqpjaf80nqbyd-python-2.7.14-env/lib/python2.7/site-packages`. Maybe I misunderstand something about how the python environment is set up...

If I run the python executable from the `-env` derivation, it can load numpy just fine, so it looks Paraview is picking up the bare install?
