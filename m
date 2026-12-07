From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgagroal: 1.6.0 -> 2.1.0
Date: Mon, 07 Dec 2026 21:50:53 +0000
Message-ID: <598959.patch.389f00062c15@nixpkgs.nixlore.dev>
In-Reply-To: <598959@nixpkgs.nixlore.dev>
References: <598959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598959/commits/389f00062c15fd296408e10879f2ff5232c5ba4b
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 .../pg/pgagroal/do-not-search-libatomic.patch | 10 ++++----
 pkgs/by-name/pg/pgagroal/package.nix          | 25 ++++++++++++++++---
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pg/pgagroal/do-not-search-libatomic.patch b/pkgs/by-name/pg/pgagroal/do-not-search-libatomic.patch
index 7f65205332b8..e943064f1829 100644
--- a/pkgs/by-name/pg/pgagroal/do-not-search-libatomic.patch
+++ b/pkgs/by-name/pg/pgagroal/do-not-search-libatomic.patch
@@ -1,8 +1,8 @@
 --- i/CMakeLists.txt
 +++ w/CMakeLists.txt
-@@ -78,12 +78,6 @@
+@@ -175,12 +175,6 @@
  endif()
- 
+
  if (${CMAKE_SYSTEM_NAME} STREQUAL "Linux")
 -  find_package(Libatomic)
 -  if (LIBATOMIC_FOUND)
@@ -10,6 +10,6 @@
 -  else ()
 -    message(FATAL_ERROR "libatomic needed")
 -  endif()
- 
-   find_package(Systemd)
-   if (SYSTEMD_FOUND)
+
+   find_package(Liburing 2.5)
+   if (LIBURING_FOUND)
diff --git a/pkgs/by-name/pg/pgagroal/package.nix b/pkgs/by-name/pg/pgagroal/package.nix
index de030d4a28e4..9eae9e2a448f 100644
--- a/pkgs/by-name/pg/pgagroal/package.nix
+++ b/pkgs/by-name/pg/pgagroal/package.nix
@@ -2,23 +2,29 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bzip2,
   cjson,
   cmake,
   docutils,
   libev,
+  liburing,
+  lz4,
   openssl,
   systemd,
+  versionCheckHook,
+  zlib,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgagroal";
-  version = "1.6.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "pgagroal";
     repo = "pgagroal";
-    rev = finalAttrs.version;
-    hash = "sha256-bgJvGJ35RdFopW88o+H1DLpG70anP197y6xrpRRrxUA=";
+    tag = finalAttrs.version;
+    hash = "sha256-/cVwph3/57PwaxIFw+lyUO2A1OqFGOEdzNQ/gQsyRnU=";
   };
 
   patches = [ ./do-not-search-libatomic.patch ];
@@ -29,17 +35,28 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bzip2
     cjson
     libev
+    lz4
     openssl
+    zlib
+    zstd
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    liburing
+    systemd
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "High-performance connection pool for PostgreSQL";
     homepage = "https://agroal.github.io/pgagroal/";
     changelog = "https://github.com/pgagroal/pgagroal/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
+    mainProgram = "pgagroal";
     maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.unix;
   };
