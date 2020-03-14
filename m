From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch
Date: Sat, 14 Mar 2020 13:45:51 +0000
Message-ID: <82582.patch.66036cb07d60@nixpkgs.nixlore.dev>
In-Reply-To: <82582@nixpkgs.nixlore.dev>
References: <82582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82582/commits/66036cb07d60f35efb9a2eb3fb45bcbf7a37f0df
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ..._PYTHONHOME-before-venv-is-processed.patch | 42 +++++++++++++++++++
 .../interpreters/python/cpython/default.nix   |  7 +++-
 .../interpreters/python/default.nix           |  1 +
 .../development/interpreters/python/tests.nix | 18 ++++----
 .../interpreters/python/wrapper.nix           |  2 +-
 5 files changed, 59 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/cpython/3.7/0001-Process-NIX_PYTHONHOME-before-venv-is-processed.patch

diff --git a/pkgs/development/interpreters/python/cpython/3.7/0001-Process-NIX_PYTHONHOME-before-venv-is-processed.patch b/pkgs/development/interpreters/python/cpython/3.7/0001-Process-NIX_PYTHONHOME-before-venv-is-processed.patch
new file mode 100644
index 000000000000..9cce1027ac9c
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/3.7/0001-Process-NIX_PYTHONHOME-before-venv-is-processed.patch
@@ -0,0 +1,42 @@
+From b56a60dd058f86d765259bfb6cb52b4bcab3ca4f Mon Sep 17 00:00:00 2001
+From: Frederik Rietdijk <fridh@fridh.nl>
+Date: Sat, 14 Mar 2020 13:42:47 +0100
+Subject: [PATCH] Process NIX_PYTHONHOME before venv is processed
+
+---
+ Lib/site.py | 12 ++++++++++++
+ 1 file changed, 12 insertions(+)
+
+diff --git a/Lib/site.py b/Lib/site.py
+index e981a14208..adc02bd023 100644
+--- a/Lib/site.py
++++ b/Lib/site.py
+@@ -462,6 +462,17 @@ def enablerlcompleter():
+ 
+     sys.__interactivehook__ = register_readline
+ 
++
++def nixenv(known_paths):
++    global PREFIXES
++    prefix = os.environ.pop("NIX_PYTHONHOME", None)
++    if prefix and not os.environ.get("PYTHONHOME", None):
++        sys.prefix = sys.exec_prefix = prefix
++        addsitepackages(known_paths, [sys.prefix])
++        PREFIXES = [sys.prefix]
++    return known_paths
++
++
+ def venv(known_paths):
+     global PREFIXES, ENABLE_USER_SITE
+ 
+@@ -569,6 +580,7 @@ def main():
+         # fix __file__ and __cached__ of already imported modules too.
+         abs_paths()
+ 
++    known_paths = nixenv(known_paths)
+     known_paths = venv(known_paths)
+     if ENABLE_USER_SITE is None:
+         ENABLE_USER_SITE = check_enableusersite()
+-- 
+2.25.1
+
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index d9d004090953..cde36934c758 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -29,6 +29,7 @@
 , rebuildBytecode ? true
 , stripBytecode ? false
 , includeSiteCustomize ? true
+, includeNixEnvPatch ? true
 }:
 
 assert x11Support -> tcl != null
@@ -121,7 +122,11 @@ in with passthru; stdenv.mkDerivation {
           sha256 = "1h18lnpx539h5lfxyk379dxwr8m2raigcjixkf133l4xy3f4bzi2";
         }
     )
-  ];
+  ] ++ optionals includeNixEnvPatch [
+    (./. + "/${sourceVersion.major}.${sourceVersion.minor}/0001-Process-NIX_PYTHONHOME-before-venv-is-processed.patch")
+  ]
+  
+  ;
 
   postPatch = ''
   '' + optionalString (x11Support && (tix != null)) ''
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 099632b1e853..6b8dd5323f69 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -148,6 +148,7 @@ in {
     rebuildBytecode = false;
     stripBytecode = true;
     includeSiteCustomize = false;
+    includeNixEnvPatch = false;
   }).overrideAttrs(old: {
     pname = "python3-minimal";
     meta = old.meta // {
diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 55065c45d576..0f63f42ef931 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -30,7 +30,7 @@ let
     # Python 2 does not support venv
     # TODO: PyPy executable name is incorrect, it should be pypy-c or pypy-3c instead of pypy and pypy3.
     plain-venv = rec {
-      env = runCommand "${python.name}-venv" {} ''
+      env = runCommand "${python.name}-plain-venv" {} ''
         ${python.interpreter} -m venv $out
       '';
       interpreter = "${env}/bin/${python.executable}";
@@ -41,14 +41,14 @@ let
     # Venv built using Python Nix environment (python.buildEnv)
     # TODO: Cannot create venv from a  nix env
     # Error: Command '['/nix/store/ddc8nqx73pda86ibvhzdmvdsqmwnbjf7-python3-3.7.6-venv/bin/python3.7', '-Im', 'ensurepip', '--upgrade', '--default-pip']' returned non-zero exit status 1.
-    # nixenv-venv = rec {
-    #   env = runCommand "${python.name}-venv" {} ''
-    #     ${pythonEnv.interpreter} -m venv $out
-    #   '';
-    #   interpreter = "${env}/bin/${pythonEnv.executable}";
-    #   is_venv = "True";
-    #   is_nixenv = "True";
-    # };
+    nixenv-venv = rec {
+      env = runCommand "${python.name}-nixenv-venv" {} ''
+        ${pythonEnv.interpreter} -m venv $out
+      '';
+      interpreter = "${env}/bin/${pythonEnv.executable}";
+      is_venv = "True";
+      is_nixenv = "True";
+    };
   };
 
   # All PyPy package builds are broken at the moment
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index dffad6b98f5e..edfc957680c3 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -37,7 +37,7 @@ let
             if [ -f "$prg" ]; then
               rm -f "$out/bin/$prg"
               if [ -x "$prg" ]; then
-                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${if permitUserSite then "" else ''--set PYTHONNOUSERSITE "true"''} ${stdenv.lib.concatStringsSep " " makeWrapperArgs}
+                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONHOME "$out" ${if permitUserSite then "" else ''--set PYTHONNOUSERSITE "true"''} ${stdenv.lib.concatStringsSep " " makeWrapperArgs}
               fi
             fi
           done
