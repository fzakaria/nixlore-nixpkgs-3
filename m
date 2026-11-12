From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] lean4: handle mimalloc-src differently
Date: Thu, 12 Nov 2026 23:14:42 +0000
Message-ID: <587419.patch.9e9cf78eca79@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/9e9cf78eca79cd950bc24b49be1dec0ffab24bce
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231442.FsbBFiQ3tHVvBhc2LXvemkjK4E5CVjH-c1dl-2Yxpkg@z>

Ideally setting FETCHCONTENT_SOURCE_DIR_MIMALLOC should be all that is
needed here. However the relevant CMakeLists.txt files ignore the
exported mimalloc_SOURCE_DIR variable [1] and assume the mimalloc source
code is found under <cmakeBuildDir>/mimalloc/src/mimalloc (where
FetchContent would have placed it).

So we might as well symlink the mimalloc source code where the build
system expects it, and turn off CMake FetchContent.

[1]: https://cmake.org/cmake/help/latest/module/FetchContent.html#variable:FETCHCONTENT_SOURCE_DIR_%3CuppercaseName%3E
---
 pkgs/by-name/le/lean4/package.nix | 51 ++++++++++++++-----------------
 1 file changed, 23 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 8d474fb65eb6..28e5a564fade 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -56,32 +56,21 @@ stdenv.mkDerivation (finalAttrs: {
     ./macos-test-flags-gnu.patch
   ];
 
-  postPatch =
-    let
-      pattern = "\${LEAN_BINARY_DIR}/../mimalloc/src/mimalloc";
-    in
-    ''
-      substituteInPlace \
-        src/CMakeLists.txt \
-        src/runtime/CMakeLists.txt \
-        stage0/src/CMakeLists.txt \
-        stage0/src/runtime/CMakeLists.txt \
-        --replace-fail '${pattern}' '${finalAttrs.mimalloc-src}'
-
-      patchShebangs --build stage0/src/bin/ src/bin/ tests/
-
-      substituteInPlace src/lean.mk.in \
-        --replace-fail 'SHELL = /usr/bin/env bash' \
-                      'SHELL = ${runtimeShell}'
-
-      substituteInPlace src/lake/Lake/CLI/Check.lean \
-        --replace-fail 'cmd := "which"' \
-                      'cmd := "${lib.getExe which}"'
-
-      substituteInPlace tests/lake/tests/fake-bwrap.sh \
-        --replace-fail 'ENV_BIN=/usr/bin/env' \
-                      'ENV_BIN=${coreutils}/bin/env'
-    '';
+  postPatch = ''
+    patchShebangs --build stage0/src/bin/ src/bin/ tests/
+
+    substituteInPlace src/lean.mk.in \
+      --replace-fail 'SHELL = /usr/bin/env bash' \
+                     'SHELL = ${runtimeShell}'
+
+    substituteInPlace src/lake/Lake/CLI/Check.lean \
+      --replace-fail 'cmd := "which"' \
+                     'cmd := "${lib.getExe which}"'
+
+    substituteInPlace tests/lake/tests/fake-bwrap.sh \
+      --replace-fail 'ENV_BIN=/usr/bin/env' \
+                     'ENV_BIN=${coreutils}/bin/env'
+  '';
 
   nativeBuildInputs = [
     cadical'
@@ -115,14 +104,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vNVZw2YsDkf0GcdFTNb/fXMQLQYvoc8P425LupPShpo=";
   };
 
+  preConfigure = ''
+    mkdir -p ''${cmakeBuildDir:-build}/mimalloc/src/
+    ln -s ${finalAttrs.mimalloc-src} ''${cmakeBuildDir:-build}/mimalloc/src/mimalloc
+  '';
+
   # Intentionally untyped i.e. no `-DFOO:BOOL=FALSE`. The top-level CMakeLists.txt will not forward
   # the flags to each stage otherwise.
   cmakeFlags = [
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
+
     "-DUSE_GITHASH=OFF"
     "-DINSTALL_CADICAL=OFF"
     "-DINSTALL_LICENSE=OFF"
-    "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
-    "-DFETCHCONTENT_SOURCE_DIR_MIMALLOC=${finalAttrs.mimalloc-src.outPath}"
 
     # Better log output with a "dumb" terminal
     "-DLEAN_EXTRA_LAKE_OPTS=--no-ansi"
