From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix for running Django on Darwin/macOS
Date: Thu, 27 Jul 2017 13:04:23 +0000
Message-ID: <27685.c318355549@nixpkgs.nixlore.dev>
In-Reply-To: <27685@nixpkgs.nixlore.dev>
References: <27685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27685#issuecomment-318355549
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff --git a/django/contrib/gis/gdal/libgdal.py b/django/contrib/gis/gdal/libgdal.py
--- a/django/contrib/gis/gdal/libgdal.py
+++ b/django/contrib/gis/gdal/libgdal.py
@@ -17,7 +17,11 @@ try:
     lib_path = settings.GDAL_LIBRARY_PATH
 except (AttributeError, EnvironmentError,
         ImportError, ImproperlyConfigured):
-    lib_path = None
+    from platform import system as _system
+    if _system() == "Darwin":
+        lib_path = "@gdal@/lib/libgdal.dylib"
+    else:
+        lib_path = "@gdal@/lib/libgdal.so"
 
 if lib_path:
     lib_names = None
diff --git a/django/contrib/gis/geos/libgeos.py b/django/contrib/gis/geos/libgeos.py
--- a/django/contrib/gis/geos/libgeos.py
+++ b/django/contrib/gis/geos/libgeos.py
@@ -26,7 +26,11 @@ try:
         lib_path = settings.GEOS_LIBRARY_PATH
     except (AttributeError, EnvironmentError,
             ImportError, ImproperlyConfigured):
-        lib_path = None
+        from platform import system as _system
+        if _system() == "Darwin":
+            lib_path = "@geos@/lib/libgeos_c.dylib"
+        else:
+            lib_path = "@geos@/lib/libgeos_c.so"
 
     # Setting the appropriate names for the GEOS-C library.
     if lib_path:
```
