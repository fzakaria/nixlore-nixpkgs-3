From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/40] Make python 2.7 deterministic.
Date: Tue, 15 Apr 2014 14:02:31 +0000
Message-ID: <2281.patch.dc2fe8335e62@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/dc2fe8335e62a9a7d2ae557396d4a22fbc7c56cb
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this kills the wininst feature as I could
not figure out how to get the .exe files deterministic.
---
 pkgs/development/interpreters/python/2.7/default.nix |  8 ++++++++
 .../interpreters/python/2.7/no-time-wininst.patch    | 12 ++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/2.7/no-time-wininst.patch

diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index 8e01ec994f04..d8ac3fb22019 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -19,6 +19,9 @@ let
     [ # Look in C_INCLUDE_PATH and LIBRARY_PATH for stuff.
       ./search-path.patch
 
+      # No time in the bdist wininst
+      ./no-time-wininst.patch
+
       # Python recompiles a Python if the mtime stored *in* the
       # pyc/pyo file differs from the mtime of the source file.  This
       # doesn't work in Nix because Nix changes the mtime of files in
@@ -84,6 +87,11 @@ let
         ln -s $out/share/man/man1/{python2.7.1.gz,python.1.gz}
 
         paxmark E $out/bin/python${majorVersion}
+        # !!! This is a stopgap measure for getting deterministic builds.
+        # It disables creation of windows installers and the lib2to3 which
+        # can rewrite python2-programs to python3.
+        rm $out/lib/python${majorVersion}/distutils/command/wininst-*.exe
+        rm $out/lib/python${majorVersion}/lib2to3/Grammar2.7.6.final.0.pickle
       '';
 
     passthru = rec {
diff --git a/pkgs/development/interpreters/python/2.7/no-time-wininst.patch b/pkgs/development/interpreters/python/2.7/no-time-wininst.patch
new file mode 100644
index 000000000000..ccac20386fe0
--- /dev/null
+++ b/pkgs/development/interpreters/python/2.7/no-time-wininst.patch
@@ -0,0 +1,12 @@
+diff -ur Python-2.7.6.orig/Lib/distutils/command/bdist_wininst.py Python-2.7.6/Lib/distutils/command/bdist_wininst.py
+--- Python-2.7.6.orig/Lib/distutils/command/bdist_wininst.py	2013-11-10 08:36:40.000000000 +0100
++++ Python-2.7.6/Lib/distutils/command/bdist_wininst.py	2014-04-11 14:49:49.789235982 +0200
+@@ -245,7 +245,7 @@
+         import time
+         import distutils
+         build_info = "Built %s with distutils-%s" % \
+-                     (time.ctime(time.time()), distutils.__version__)
++                     (time.ctime(0), distutils.__version__)
+         lines.append("build_info=%s" % build_info)
+         return string.join(lines, "\n")
+ 
