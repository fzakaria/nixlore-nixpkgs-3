From: "Andrew R. M" <nixy@nixy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hy: 0.15 -> 0.16
Date: Mon, 18 Mar 2019 22:25:59 +0000
Message-ID: <57882.patch.a453041e3f50@nixpkgs.nixlore.dev>
In-Reply-To: <57882@nixpkgs.nixlore.dev>
References: <57882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57882/commits/a453041e3f50587fdc98c0ff77fb2d3199e35ace
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hy/bytecode-error-handling.patch          | 27 +++++++++++++++++++
 pkgs/development/interpreters/hy/default.nix  |  7 +++--
 .../fastentrypoints/default.nix               | 18 +++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/interpreters/hy/bytecode-error-handling.patch
 create mode 100644 pkgs/development/python-modules/fastentrypoints/default.nix

diff --git a/pkgs/development/interpreters/hy/bytecode-error-handling.patch b/pkgs/development/interpreters/hy/bytecode-error-handling.patch
new file mode 100644
index 000000000000..85acd1b0056c
--- /dev/null
+++ b/pkgs/development/interpreters/hy/bytecode-error-handling.patch
@@ -0,0 +1,27 @@
+diff --git a/hy/importer.py b/hy/importer.py
+index 0e59498..6d31004 100644
+--- a/hy/importer.py
++++ b/hy/importer.py
+@@ -467,9 +467,10 @@ else:
+         if cfile is None:
+             cfile = cache_from_source(filename)
+ 
+-        f = tempfile.NamedTemporaryFile('wb', dir=os.path.split(cfile)[0],
+-                                        delete=False)
++        f = None
+         try:
++            f = tempfile.NamedTemporaryFile('wb', dir=os.path.split(cfile)[0],
++                                            delete=False)
+             f.write('\0\0\0\0')
+             f.write(struct.pack('<I', timestamp))
+             f.write(marshal.dumps(codeobject))
+@@ -489,7 +490,8 @@ else:
+             os.rename(f.name, cfile)
+         except OSError:
+             try:
+-                os.unlink(f.name)
++                if f is not None:
++                    os.unlink(f.name)
+             except OSError:
+                 pass
+ 
diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
index 02ce07bdf471..1f0df81bfb5d 100644
--- a/pkgs/development/interpreters/hy/default.nix
+++ b/pkgs/development/interpreters/hy/default.nix
@@ -2,17 +2,20 @@
 
 pythonPackages.buildPythonApplication rec {
   name = "hy-${version}";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchurl {
     url = "mirror://pypi/h/hy/${name}.tar.gz";
-    sha256 = "01vzaib1imr00j5d7f7xk44v800h06s3yv9inhlqm6f3b25ywpl1";
+    sha256 = "00lq38ppikrpyw38fn5iy9iwrsamsv22507cp146dsjbzkwjpzrd";
   };
 
+  patches = [ ./bytecode-error-handling.patch ];
+
   propagatedBuildInputs = with pythonPackages; [
     appdirs
     astor
     clint
+    fastentrypoints
     funcparserlib
     rply
   ];
diff --git a/pkgs/development/python-modules/fastentrypoints/default.nix b/pkgs/development/python-modules/fastentrypoints/default.nix
new file mode 100644
index 000000000000..4a921b2390d7
--- /dev/null
+++ b/pkgs/development/python-modules/fastentrypoints/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, buildPythonPackage, fetchPypi, pytest }:
+
+buildPythonPackage rec {
+  pname = "fastentrypoints";
+  version = "0.12";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "02s1j8i2dzbpbwgq2a3fiqwm3cnmhii2qzc0k42l0rdxd4a4ya7z";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Makes entry_points specified in setup.py load more quickly";
+    homepage = https://github.com/ninjaaron/fast-entry_points;
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ nixy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90c97e1548e4..4bbb41791410 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1880,6 +1880,8 @@ in {
 
   fastcache = callPackage ../development/python-modules/fastcache { };
 
+  fastentrypoints = callPackage ../development/python-modules/fastentrypoints { };
+
   functools32 = callPackage ../development/python-modules/functools32 { };
 
   future-fstrings = callPackage ../development/python-modules/future-fstrings { };
