From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woff2: 1.0.2 -> 1.0.3
Date: Fri, 18 Dec 2026 07:12:51 +0000
Message-ID: <604085.patch.82fb054fe4e3@nixpkgs.nixlore.dev>
In-Reply-To: <604085@nixpkgs.nixlore.dev>
References: <604085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604085/commits/82fb054fe4e33ef357631c238ec89266ec0ef2d4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/google/woff2/releases/tag/v1.0.3
(cherry picked from commit a8160f4bc97f6e2dc2e6771b7103027b391c466d)
---
 pkgs/by-name/wo/woff2/gcc15.patch | 37 -------------------------------
 pkgs/by-name/wo/woff2/package.nix | 14 +++---------
 2 files changed, 3 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/wo/woff2/gcc15.patch

diff --git a/pkgs/by-name/wo/woff2/gcc15.patch b/pkgs/by-name/wo/woff2/gcc15.patch
deleted file mode 100644
index 7ba9eee11f1d..000000000000
--- a/pkgs/by-name/wo/woff2/gcc15.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 08ece7871775c0d7bf4fdff64b961cdc256adf6c Mon Sep 17 00:00:00 2001
-From: Sergei Trofimovich <slyich@gmail.com>
-Date: Fri, 2 Aug 2024 22:12:03 +0100
-Subject: [PATCH] include/woff2/output.h: add missing <stdint.h> include
-
-Without the change `woff2` build fails on upcoming `gcc-15` as:
-
-    In file included from src/woff2_out.cc:9:
-    include/woff2/output.h:73:25: error: expected ')' before '*' token
-       73 |   WOFF2MemoryOut(uint8_t* buf, size_t buf_size);
-          |                 ~       ^
-          |                         )
-    include/woff2/output.h:79:3: error: 'uint8_t' does not name a type
-       79 |   uint8_t* buf_;
-          |   ^~~~~~~
-    include/woff2/output.h:16:1: note: 'uint8_t' is defined in header '<cstdint>';
-      this is probably fixable by adding '#include <cstdint>'
-       15 | #include <string>
-      +++ |+#include <cstdint>
-       16 |
----
- include/woff2/output.h | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/include/woff2/output.h b/include/woff2/output.h
-index dc78ccf..b12d538 100644
---- a/include/woff2/output.h
-+++ b/include/woff2/output.h
-@@ -9,6 +9,8 @@
- #ifndef WOFF2_WOFF2_OUT_H_
- #define WOFF2_WOFF2_OUT_H_
- 
-+#include <stdint.h>
-+
- #include <algorithm>
- #include <cstring>
- #include <memory>
diff --git a/pkgs/by-name/wo/woff2/package.nix b/pkgs/by-name/wo/woff2/package.nix
index d4fbcea8fe43..f459fef6771b 100644
--- a/pkgs/by-name/wo/woff2/package.nix
+++ b/pkgs/by-name/wo/woff2/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "woff2";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "woff2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-npB7dVjLZXQINa8UtcPtQKdB1Be6c8I5QfkCaEZ5hI4=";
+    hash = "sha256-N8A/Y56BlD7LIiEUdsnSSI0rm760J54XkmlH+Lk82aE=";
   };
 
   outputs = [
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Need to explicitly link to brotlicommon
-  patches = lib.optional static ./brotli-static.patch ++ [ ./gcc15.patch ];
+  patches = lib.optional static ./brotli-static.patch;
 
   nativeBuildInputs = [
     cmake
@@ -46,14 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # without this binaries only get built if shared libs are disable
     sed 's@^if (NOT BUILD_SHARED_LIBS)$@if (TRUE)@g' -i CMakeLists.txt
-
-    # Fix the build with CMake 4.
-    #
-    # See: <https://github.com/google/woff2/issues/183>
-    substituteInPlace CMakeLists.txt \
-      --replace-fail \
-        'cmake_minimum_required(VERSION 2.8.6)' \
-        'cmake_minimum_required(VERSION 3.10)'
   '';
 
   __structuredAttrs = true;
