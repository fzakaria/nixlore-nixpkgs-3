From: "Andrew Kelley" <superjoe30@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cldoc: init at 1.9
Date: Wed, 26 Aug 2015 03:31:18 +0000
Message-ID: <9448.patch.9364104016c1@nixpkgs.nixlore.dev>
In-Reply-To: <9448@nixpkgs.nixlore.dev>
References: <9448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9448/commits/9364104016c16a5ec8eb60a5113957458e40f29c
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/documentation/cldoc/default.nix     | 33 +++++++++++++
 .../documentation/cldoc/find-libclang.patch   | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/tools/documentation/cldoc/default.nix
 create mode 100644 pkgs/development/tools/documentation/cldoc/find-libclang.patch

diff --git a/pkgs/development/tools/documentation/cldoc/default.nix b/pkgs/development/tools/documentation/cldoc/default.nix
new file mode 100644
index 000000000000..038edac1e73b
--- /dev/null
+++ b/pkgs/development/tools/documentation/cldoc/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, pythonPackages, fetchFromGitHub, llvmPackages }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "cldoc-${version}";
+  version = "1.9";
+
+  src = fetchFromGitHub {
+    owner = "jessevdk";
+    repo = "cldoc";
+    rev = "v${version}";
+    sha256 = "126p0ryzr9dpbpigpvs7bfl2fzyaqvsp9yr2022kf5p974cwkafw";
+  };
+
+  patches = [ ./find-libclang.patch ];
+
+  propagatedBuildInputs = [
+    pythonPackages.pyparsing1
+    llvmPackages.clang-unwrapped
+  ];
+
+  postPatch = ''
+    substituteInPlace "./cldoc/tree.py" \
+      --replace "NIXOS_CLANG_SO" "${llvmPackages.clang-unwrapped}/lib/libclang.so"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "clang based documentation generator for C and C++";
+    platforms = platforms.unix;
+    homepage = https://jessevdk.github.io/cldoc/;
+    license = licenses.gpl2;
+    maintainers = [ maintainers.andrewrk ];
+  };
+}
diff --git a/pkgs/development/tools/documentation/cldoc/find-libclang.patch b/pkgs/development/tools/documentation/cldoc/find-libclang.patch
new file mode 100644
index 000000000000..8d37e55b74f0
--- /dev/null
+++ b/pkgs/development/tools/documentation/cldoc/find-libclang.patch
@@ -0,0 +1,47 @@
+diff --git a/cldoc/tree.py b/cldoc/tree.py
+index 845f8ba..1402dc9 100644
+--- a/cldoc/tree.py
++++ b/cldoc/tree.py
+@@ -30,40 +30,7 @@ import os, sys, sets, re, glob, platform
+ 
+ from ctypes.util import find_library
+ 
+-if platform.system() == 'Darwin':
+-    libclangs = [
+-        '/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/lib/libclang.dylib',
+-        '/Library/Developer/CommandLineTools/usr/lib/libclang.dylib'
+-    ]
+-
+-    found = False
+-
+-    for libclang in libclangs:
+-        if os.path.exists(libclang):
+-            cindex.Config.set_library_path(os.path.dirname(libclang))
+-            found = True
+-            break
+-
+-    if not found:
+-        lname = find_library("clang")
+-
+-        if not lname is None:
+-            cindex.Config.set_library_file(lname)
+-else:
+-    versions = [None, '3.5', '3.4', '3.3', '3.2']
+-
+-    for v in versions:
+-        name = 'clang'
+-
+-        if not v is None:
+-            name += '-' + v
+-
+-        lname = find_library(name)
+-
+-        if not lname is None:
+-            cindex.Config.set_library_file(lname)
+-            break
+-
++cindex.Config.set_library_file("NIXOS_CLANG_SO")
+ testconf = cindex.Config()
+ 
+ try:
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66b2619ec7c9..539e58dc8a01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5417,6 +5417,8 @@ let
 
   "cl-launch" = callPackage ../development/tools/misc/cl-launch {};
 
+  cldoc = callPackage ../development/tools/documentation/cldoc { };
+
   coan = callPackage ../development/tools/analysis/coan { };
 
   complexity = callPackage ../development/tools/misc/complexity { };
