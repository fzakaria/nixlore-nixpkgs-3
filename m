From: "Pavel Chuprikov" <pschuprikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bear: ignore wrapper calls
Date: Wed, 02 Nov 2016 01:07:36 +0000
Message-ID: <20070.patch.428ab142c4ad@nixpkgs.nixlore.dev>
In-Reply-To: <20070@nixpkgs.nixlore.dev>
References: <20070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20070/commits/428ab142c4ad0c863020097d86300001d757d355
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix #20056
---
 .../tools/build-managers/bear/default.nix     |  2 ++
 .../build-managers/bear/ignore_wrapper.patch  | 31 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/bear/ignore_wrapper.patch

diff --git a/pkgs/development/tools/build-managers/bear/default.nix b/pkgs/development/tools/build-managers/bear/default.nix
index 0f0ee5979206..2bfec89aa660 100644
--- a/pkgs/development/tools/build-managers/bear/default.nix
+++ b/pkgs/development/tools/build-managers/bear/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # all fail
 
+  patches = [ ./ignore_wrapper.patch ];
+
   meta = with stdenv.lib; {
     description = "Tool that generates a compilation database for clang tooling";
     longDescription = ''
diff --git a/pkgs/development/tools/build-managers/bear/ignore_wrapper.patch b/pkgs/development/tools/build-managers/bear/ignore_wrapper.patch
new file mode 100644
index 000000000000..16d7a9bfd3e4
--- /dev/null
+++ b/pkgs/development/tools/build-managers/bear/ignore_wrapper.patch
@@ -0,0 +1,31 @@
+--- Bear-2.2.1-src/bear/main.py.in	1970-01-01 01:00:01.000000000 +0100
++++ Bear-2.2.1-src-patch/bear/main.py.in	2016-11-02 20:23:38.050134984 +0100
+@@ -48,6 +48,7 @@
+ import shutil
+ import contextlib
+ import logging
++from distutils.spawn import find_executable
+ 
+ # Ignored compiler options map for compilation database creation.
+ # The map is used in `split_command` method. (Which does ignore and classify
+@@ -447,7 +448,6 @@
+     # do extra check on number of source files
+     return result if result.files else None
+ 
+-
+ def split_compiler(command):
+     """ A predicate to decide the command is a compiler call or not.
+ 
+@@ -467,7 +467,11 @@
+                    for pattern in COMPILER_CPP_PATTERNS)
+ 
+     if command:  # not empty list will allow to index '0' and '1:'
+-        executable = os.path.basename(command[0])
++        absolute_executable = os.path.realpath(find_executable(command[0]))
++        if 'wrapper' in absolute_executable:
++            return None
++
++        executable = os.path.basename(absolute_executable)
+         parameters = command[1:]
+         # 'wrapper' 'parameters' and
+         # 'wrapper' 'compiler' 'parameters' are valid.
