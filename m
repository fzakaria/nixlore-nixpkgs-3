From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cairocffi: fix the dlopen paths in OSX
Date: Thu, 16 Feb 2017 15:54:14 +0000
Message-ID: <22870.patch.77925f4a1807@nixpkgs.nixlore.dev>
In-Reply-To: <22870@nixpkgs.nixlore.dev>
References: <22870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22870/commits/77925f4a180707b37eccfb502124582fcf306422
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cairocffi/dlopen-paths.osx.patch          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  7 +--
 2 files changed, 49 insertions(+), 3 deletions(-)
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
index 0474240e249c..d453ee826264 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3483,9 +3483,10 @@ in {
           sha256 = "0gb570z3ivf1b0ixsk526n3h29m8c5rhjsiyam7rr3x80dp65cdl";
       })
 
-      ../development/python-modules/cairocffi/dlopen-paths.patch
       ../development/python-modules/cairocffi/fix_test_scaled_font.patch
-    ];
+    ] ++ ( if stdenv.isDarwin
+      then [ ../development/python-modules/cairocffi/dlopen-paths.osx.patch ]
+      else [ ../development/python-modules/cairocffi/dlopen-paths.patch ] );
 
     postPatch = ''
       # Hardcode cairo library path
@@ -3496,7 +3497,7 @@ in {
 
     meta = {
       homepage = https://github.com/SimonSapin/cairocffi;
-      license = "bsd";
+      license = licenses.bsd3;
       description = "cffi-based cairo bindings for Python";
     };
   };
