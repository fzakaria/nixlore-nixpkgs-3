From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Sat, 17 Mar 2018 03:29:37 +0000
Message-ID: <36893.c373891000@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373891000
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I tried following Meson patch

```patch
--- a/mesonbuild/modules/gnome.py
+++ b/mesonbuild/modules/gnome.py
@@ -419,6 +419,17 @@
         scan_command += ['--no-libtool', '--namespace=' + ns, '--nsversion=' + nsversion, '--warn-all',
                          '--output', '@OUTPUT@']
 
+        if isinstance(girtarget, build.SharedLibrary):
+            fallback_libpath = girtarget.get_custom_install_dir()[0]
+            print('++++++++++++++++++++++', fallback_libpath)
+            if fallback_libpath is None or fallback_libpath is True:
+                fallback_libpath = state.environment.get_shared_lib_dir()
+                print('****************************', fallback_libpath)
+
+            fallback_libpath = os.path.join(state.environment.get_prefix(), fallback_libpath) # make sure the path is absolute
+            print('-----------------------', fallback_libpath)
+            scan_command += ['--fallback-library-path=' + fallback_libpath]
+
         header = kwargs.pop('header', None)
         if header:
             if not isinstance(header, str):
```

but it does not seem to work at all with `libgweather.so`. I can comment out the `--fallback-library-path` option and it will do the same. On the other hand, the following patch works even with the `--fallback-library-path` commented out.

```patch
--- a/libgweather/meson.build
+++ b/libgweather/meson.build
@@ -62,6 +62,7 @@
   include_directories: root_inc,
   dependencies: deps_libgweather,
   version: libgweather_so_version,
+  install_dir: libdir,
   install: true,
 )
 ```

Apparently, meson somehow passes `install_dir` to gobject-introspection, no idea how since there is no libtool involved.
