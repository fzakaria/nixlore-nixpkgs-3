From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cairocffi: 0.7.2 -> 0.8.0
Date: Sun, 12 Feb 2017 06:12:17 +0000
Message-ID: <22693.patch.2d9718201a7d@nixpkgs.nixlore.dev>
In-Reply-To: <22693@nixpkgs.nixlore.dev>
References: <22693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22693/commits/2d9718201a7db77207162a8d004ef83a5527bf95
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cairocffi/dlopen-paths.osx.patch          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 24 +++++-----
 2 files changed, 56 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/python-modules/cairocffi/dlopen-paths.osx.patch

diff --git a/pkgs/development/python-modules/cairocffi/dlopen-paths.osx.patch b/pkgs/development/python-modules/cairocffi/dlopen-paths.osx.patch
new file mode 100644
index 000000000000..d3dc76ec73cb
--- /dev/null
+++ b/pkgs/development/python-modules/cairocffi/dlopen-paths.osx.patch
@@ -0,0 +1,45 @@
+commit 705dc9a55bd160625d9996e63fc7dc532d0ad0ab (modified)
+
+    Patch dlopen() to allow direct paths to all required libs
+    
+    This patch is OSX specific
+
+diff --git a/cairocffi/__init__.py b/cairocffi/__init__.py
+index 718aa7f..1a1dcff 100644
+--- a/cairocffi/__init__.py
++++ b/cairocffi/__init__.py
+@@ -27,20 +27,22 @@ VERSION = '0.7.2'
+ version = '1.10.0'
+ version_info = (1, 10, 0)
+ 
++# Use hardcoded soname, because ctypes.util use gcc/objdump which shouldn't be required for runtime
++_LIBS = {
++    'cairo': '@cairo@/lib/libcairo.2.dylib',
++    'glib-2.0': '@glib@/lib/libglib-2.0.0.dylib',
++    'gobject-2.0': '@glib@/lib/libgobject-2.0.0.dylib',
++    'gdk_pixbuf-2.0': '@gdk_pixbuf@/lib/libgdk_pixbuf-2.0.0.dylib',
++}
+ 
+-def dlopen(ffi, *names):
++def dlopen(ffi, name, *names):
+     """Try various names for the same library, for different platforms."""
+-    for name in names:
+-        for lib_name in [name, 'lib' + name]:
+-            try:
+-                path = ctypes.util.find_library(lib_name)
+-                if path:
+-                    lib = ffi.dlopen(path)
+-                    if lib:
+-                        return lib
+-            except OSError:
+-                pass
+-    raise OSError("dlopen() failed to load a library: %s" % ' / '.join(names))
++    path = _LIBS.get(name, None)
++    if path:
++        lib = ffi.dlopen(path)
++        if lib:
++            return lib
++    raise OSError("dlopen() failed to load a library: %s as %s" % (name, path))
+ 
+ 
+ cairo = dlopen(ffi, 'cairo', 'cairo-2')
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d673fe45f22a..7aa9148c6483 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3446,11 +3446,13 @@ in {
 
 
   cairocffi = buildPythonPackage rec {
-    name = "cairocffi-0.7.2";
+    pname = "cairocffi";
+    version = "0.8.0";
+    name = "${pname}-${version}";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/c/cairocffi/${name}.tar.gz";
-      sha256 = "e42b4256d27bd960cbf3b91a6c55d602defcdbc2a73f7317849c80279feeb975";
+    src = self.fetchPypi {
+      inherit pname version;
+      sha256 = "0i9m3p39g9wrkpjvpawch2qmnmm3cnim7niz3nmmbcp2hrkixwk5";
     };
 
     LC_ALL = "en_US.UTF-8";
@@ -3464,6 +3466,7 @@ in {
     buildInputs = with self; [ pytest pkgs.glibcLocales ];
     propagatedBuildInputs = with self; [ pkgs.cairo cffi ];
 
+
     checkPhase = ''
       py.test $out/${python.sitePackages}
     '';
@@ -3473,15 +3476,10 @@ in {
     # OSError: dlopen() failed to load a library: gdk_pixbuf-2.0 / gdk_pixbuf-2.0-0
 
     patches = [
-      # This patch from PR substituted upstream
-      (pkgs.fetchpatch {
-          url = "https://github.com/avnik/cairocffi/commit/2266882e263c5efc87350cf016d117b2ec6a1d59.patch";
-          sha256 = "0gb570z3ivf1b0ixsk526n3h29m8c5rhjsiyam7rr3x80dp65cdl";
-      })
-
-      ../development/python-modules/cairocffi/dlopen-paths.patch
       ../development/python-modules/cairocffi/fix_test_scaled_font.patch
-    ];
+    ] ++ ( if stdenv.isDarwin
+      then [ ../development/python-modules/cairocffi/dlopen-paths.osx.patch ]
+      else [ ../development/python-modules/cairocffi/dlopen-paths.patch ] );
 
     postPatch = ''
       # Hardcode cairo library path
@@ -3492,7 +3490,7 @@ in {
 
     meta = {
       homepage = https://github.com/SimonSapin/cairocffi;
-      license = "bsd";
+      license = licenses.bsd3;
       description = "cffi-based cairo bindings for Python";
     };
   };
