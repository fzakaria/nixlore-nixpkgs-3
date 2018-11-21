From: "hark" <hark@puscii.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mididings package
Date: Wed, 21 Nov 2018 22:58:20 +0000
Message-ID: <50898.patch.32a47646a2c7@nixpkgs.nixlore.dev>
In-Reply-To: <50898@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898/commits/32a47646a2c7be9fb9250ba3a94fa273c686088f
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mididings/0001-add-boost-suffix.patch     | 25 +++++++
 .../python-modules/mididings/default.nix      | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 3 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/python-modules/mididings/0001-add-boost-suffix.patch
 create mode 100644 pkgs/development/python-modules/mididings/default.nix

diff --git a/pkgs/development/python-modules/mididings/0001-add-boost-suffix.patch b/pkgs/development/python-modules/mididings/0001-add-boost-suffix.patch
new file mode 100644
index 000000000000..6189641fe448
--- /dev/null
+++ b/pkgs/development/python-modules/mididings/0001-add-boost-suffix.patch
@@ -0,0 +1,25 @@
+From a2838023e1b984864067cba2c38ff4ecbcbc0420 Mon Sep 17 00:00:00 2001
+From: hark <hark@puscii.nl>
+Date: Wed, 21 Nov 2018 18:36:54 +0100
+Subject: [PATCH] add boost suffix
+
+---
+ setup.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/setup.py b/setup.py
+index 6376278..d12e969 100755
+--- a/setup.py
++++ b/setup.py
+@@ -128,7 +128,7 @@ def boost_lib_name(name, add_suffixes=[]):
+     Try to figure out the correct boost library name (with or without "-mt"
+     suffix, or with any of the given additional suffixes).
+     """
+-    for suffix in add_suffixes + ['', '-mt']:
++    for suffix in add_suffixes + ['', '-mt', '36']:
+         for libdir in lib_dirs():
+             for ext in ['so'] + ['dylib'] * (sys.platform == 'darwin'):
+                 libname = 'lib%s%s.%s' % (name, suffix, ext)
+-- 
+2.19.1
+
diff --git a/pkgs/development/python-modules/mididings/default.nix b/pkgs/development/python-modules/mididings/default.nix
new file mode 100644
index 000000000000..f6e7414c90d8
--- /dev/null
+++ b/pkgs/development/python-modules/mididings/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, buildPythonPackage
+, stdenv
+, python
+, fetchFromGitHub
+, pkgs
+, libjack2
+, alsaLib
+, pkgconfig
+, glib
+, boost
+, python36Packages
+}:
+
+buildPythonPackage rec {
+  pname = "mididings";
+  version = "unstable-2015-11-17";
+
+
+  patches = [ ./0001-add-boost-suffix.patch ];
+
+  LIBRARY_PATH="${(pkgs.boost.override {enablePython = true; inherit python; })}/lib";
+  
+  nativeBuildInputs = [ 
+	pkgconfig 
+	];
+
+  buildInputs = with pkgs; [
+      (boost.override {
+        enablePython = true;
+        inherit python;
+      })
+  	 glib
+         libjack2
+	 alsaLib
+    	pkgconfig 
+    ];
+
+  runtimeDeps = [
+    python36Packages.decorator
+  ];
+   propagatedBuildInputs = [ python36Packages.pytest 
+ 		   python36Packages.decorator 
+		   python36Packages.pyliblo 
+                   python36Packages.dbus-python
+                   python36Packages.pyinotify 
+                   python36Packages.tkinter  ];
+
+
+   checkInputs = [ python36Packages.pytest 
+ 		   python36Packages.decorator 
+		   python36Packages.pyliblo 
+                   python36Packages.dbus-python
+                   python36Packages.pyinotify 
+                   python36Packages.tkinter  ];
+
+  src = fetchFromGitHub {
+    owner = "dsacre";
+    repo = "mididings";
+    rev = "bbec99a8c878a2a7029e78e84fc736e4a68ed5a0";
+    sha256 = "1pdf5mib87zy7yjh9vpasja419h28wvgq6x5hw2hkm7bg9ds4p2m";
+  };
+  #doCheck = false;
+  #checkPhase = ''
+  #  echo check
+  #'';
+
+  meta = {
+    description = "midi router";
+    homepage = https://github.com/dsacre/mididings;
+    license = lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e6d0e750ad5..b3417f7f6524 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22699,4 +22699,7 @@ with pkgs;
   };
 
   tsung = callPackage ../applications/networking/tsung {};
+
+  mididings = python3Packages.callPackage ../development/python-modules/mididings { };
+
 }
