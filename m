From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/80] UWSGI cross-compile
Date: Thu, 23 May 2019 20:54:44 +0000
Message-ID: <61972.patch.6d0fb783003f@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/6d0fb783003f36a0b762bc709b6d149bea5bb4b8
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uwsgi/cross-compile.patch | 42 ++++++++++++++++++++++++++
 pkgs/servers/uwsgi/default.nix         | 26 +++++++++++-----
 2 files changed, 61 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/servers/uwsgi/cross-compile.patch

diff --git a/pkgs/servers/uwsgi/cross-compile.patch b/pkgs/servers/uwsgi/cross-compile.patch
new file mode 100644
index 000000000000..7354272c2f36
--- /dev/null
+++ b/pkgs/servers/uwsgi/cross-compile.patch
@@ -0,0 +1,42 @@
+diff -ru ../uwsgi-2.0.17.1.orig/plugins/python/uwsgiplugin.py ./plugins/python/uwsgiplugin.py
+--- ../uwsgi-2.0.17.1.orig/plugins/python/uwsgiplugin.py        2018-11-14 22:23:36.324008771 -0800
++++ ./plugins/python/uwsgiplugin.py     2018-11-15 08:18:35.583534519 -0800
+@@ -13,7 +13,10 @@
+ NAME='python'
+ GCC_LIST = ['python_plugin', 'pyutils', 'pyloader', 'wsgi_handlers', 'wsgi_headers', 'wsgi_subhandler', 'web3_subhandler', 'pump_subhandler', 'gil', 'uwsgi_pymodule', 'profiler', 'symimporter', 'tracebacker', 'raw']
+ 
+-CFLAGS = ['-I' + sysconfig.get_python_inc(), '-I' + sysconfig.get_python_inc(plat_specific=True) ] 
++if 'HOST_PYTHON' in os.environ:
++    CFLAGS = [ os.environ['HOST_PYTHON_CFLAGS'] ]
++else:
++    CFLAGS = ['-I' + sysconfig.get_python_inc(), '-I' + sysconfig.get_python_inc(plat_specific=True) ] 
+ LDFLAGS = []
+ 
+ if not 'UWSGI_PYTHON_NOLIB' in os.environ:
+@@ -50,15 +53,18 @@
+         if '-lutil' in LIBS:
+             LIBS.append('-lutil')
+     else:
+-        try:
+-            libdir = sysconfig.get_config_var('LIBDIR')
+-        except:
+-            libdir = "%s/lib" % sysconfig.PREFIX
++        if 'HOST_PYTHON_LDFLAGS' in os.environ:
++            LDFLAGS.append(os.environ['HOST_PYTHON_LDFLAGS'])
++        else:
++            try:
++                libdir = sysconfig.get_config_var('LIBDIR')
++            except:
++                libdir = "%s/lib" % sysconfig.PREFIX
+ 
+-        LDFLAGS.append("-L%s" % libdir)
+-        LDFLAGS.append("-Wl,-rpath,%s" % libdir)
++            LDFLAGS.append("-L%s" % libdir)
++            LDFLAGS.append("-Wl,-rpath,%s" % libdir)
+ 
+-        os.environ['LD_RUN_PATH'] = "%s" % libdir
++            os.environ['LD_RUN_PATH'] = "%s" % libdir
+ 
+         LIBS.append('-lpython%s' % get_python_version())
+ else:
+
diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
index 4045db5e5f22..b5f2d345fe61 100644
--- a/pkgs/servers/uwsgi/default.nix
+++ b/pkgs/servers/uwsgi/default.nix
@@ -7,14 +7,20 @@
 , ruby, php-embed, mysql
 }:
 
-let pythonPlugin = pkg : lib.nameValuePair "python${if pkg ? isPy2 then "2" else "3"}" {
-                           interpreter = pkg.interpreter;
+let crossCompileEnv = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform)
+                        { _PYTHON_HOST_PLATFORM = stdenv.hostPlatform.config;
+                          HOST_PYTHON = "${python3}";
+                          HOST_PYTHON_CFLAGS = "-I${python3}/include/python3.6";
+                          HOST_PYTHON_LDFLAGS = "-L${python3}/lib -Wl,-rpath,${python3}/lib"; };
+
+    pythonPlugin = pkg : lib.nameValuePair "python${if pkg ? isPy2 then "2" else "3"}" {
+                           interpreter = pkg.nativePython.interpreter;
                            path = "plugins/python";
                            inputs = [ pkg ncurses ];
                            install = ''
                              install -Dm644 uwsgidecorators.py $out/${pkg.sitePackages}/uwsgidecorators.py
-                             ${pkg.executable} -m compileall $out/${pkg.sitePackages}/
-                             ${pkg.executable} -O -m compileall $out/${pkg.sitePackages}/
+                             ${pkg.nativePython.executable} -m compileall $out/${pkg.sitePackages}/
+                             ${pkg.nativePython.executable} -O -m compileall $out/${pkg.sitePackages}/
                            '';
                          };
 
@@ -47,7 +53,7 @@ let pythonPlugin = pkg : lib.nameValuePair "python${if pkg ? isPy2 then "2" else
     needed = builtins.map getPlugin plugins;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (rec {
   name = "uwsgi-${version}";
   version = "2.0.17.1";
 
@@ -69,6 +75,9 @@ stdenv.mkDerivation rec {
                  ++ lib.optional withSystemd "systemd_logger"
                  );
 
+  patches = stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform)
+    [ ./cross-compile.patch ];
+
   passthru = {
     inherit python2 python3;
   };
@@ -81,6 +90,7 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     mkdir -p $pluginDir
     python3 uwsgiconfig.py --build nixos
+    set -e
     ${lib.concatMapStringsSep ";" (x: "${x.preBuild or ""}\n ${x.interpreter or "python3"} uwsgiconfig.py --plugin ${x.path} nixos ${x.name}") needed}
   '';
 
@@ -89,7 +99,9 @@ stdenv.mkDerivation rec {
     ${lib.concatMapStringsSep "\n" (x: x.install or "") needed}
   '';
 
-  NIX_CFLAGS_LINK = [ "-lsystemd" ] ++ lib.concatMap (x: x.NIX_CFLAGS_LINK or []) needed;
+  NIX_CFLAGS_LINK =
+   lib.optional withSystemd [ "-lsystemd" ] ++
+   lib.concatMap (x: x.NIX_CFLAGS_LINK or []) needed;
 
   meta = with stdenv.lib; {
     homepage = http://uwsgi-docs.readthedocs.org/en/latest/;
@@ -98,4 +110,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ abbradar schneefux ];
     platforms = platforms.linux;
   };
-}
+} // crossCompileEnv)
