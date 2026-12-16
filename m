From: "Andrew Field" <27866671+andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libodb-sqlite: init at 2.5
Date: Wed, 16 Dec 2026 11:05:47 +0000
Message-ID: <603151.patch.7c154f35371a@nixpkgs.nixlore.dev>
In-Reply-To: <603151@nixpkgs.nixlore.dev>
References: <603151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603151/commits/7c154f35371a1b44b70512e4016e9b201e6d3662
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bd/bdep/package.nix              |  4 +-
 pkgs/by-name/bp/bpkg/package.nix              |  4 +-
 pkgs/by-name/li/libodb-sqlite_2_5/package.nix | 66 +++++++++++++++++++
 3 files changed, 70 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/li/libodb-sqlite_2_5/package.nix

diff --git a/pkgs/by-name/bd/bdep/package.nix b/pkgs/by-name/bd/bdep/package.nix
index 3c5509f76b7f..0def2a1c83a5 100644
--- a/pkgs/by-name/bd/bdep/package.nix
+++ b/pkgs/by-name/bd/bdep/package.nix
@@ -6,7 +6,7 @@
   libbpkg,
   libbutl,
   libodb,
-  libodb-sqlite,
+  libodb-sqlite_2_5,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? !enableShared,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libbpkg
     libbutl
     libodb
-    libodb-sqlite
+    libodb-sqlite_2_5
   ];
 
   build2ConfigureFlags = [
diff --git a/pkgs/by-name/bp/bpkg/package.nix b/pkgs/by-name/bp/bpkg/package.nix
index cf4f45450711..f4c8651003dc 100644
--- a/pkgs/by-name/bp/bpkg/package.nix
+++ b/pkgs/by-name/bp/bpkg/package.nix
@@ -7,7 +7,7 @@
   libbpkg,
   libbutl,
   libodb,
-  libodb-sqlite,
+  libodb-sqlite_2_5,
   openssl,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? !enableShared,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libbpkg
     libbutl
     libodb
-    libodb-sqlite
+    libodb-sqlite_2_5
   ];
   nativeCheckInputs = [
     git
diff --git a/pkgs/by-name/li/libodb-sqlite_2_5/package.nix b/pkgs/by-name/li/libodb-sqlite_2_5/package.nix
new file mode 100644
index 000000000000..98b3417553eb
--- /dev/null
+++ b/pkgs/by-name/li/libodb-sqlite_2_5/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  build2,
+  fetchurl,
+  libodb_2_5,
+  sqlite,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? !enableShared,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libodb-sqlite_2_5";
+  version = "2.5.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchurl {
+    url = "https://pkg.cppget.org/1/stable/odb/libodb-sqlite-${finalAttrs.version}.tar.gz";
+    hash = "sha256-soq3OpAlVLum65um9MkJnR4Vgm3nofpPumRRpBCFb70=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    build2
+  ];
+  buildInputs = [
+    libodb_2_5
+  ];
+  propagatedBuildInputs = [
+    sqlite
+  ];
+
+  build2ConfigureFlags = [
+    "config.bin.lib=${build2.configSharedStatic enableShared enableStatic}"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "SQLite ODB runtime library";
+    longDescription = ''
+      ODB is an object-relational mapping (ORM) system for C++. It provides
+      tools, APIs, and library support that allow you to persist C++ objects
+      to a relational database (RDBMS) without having to deal with tables,
+      columns, or SQL and without manually writing any of the mapping code.
+      For more information see:
+
+      http://www.codesynthesis.com/products/odb/
+
+      This package contains the SQLite ODB runtime library. Every application
+      that includes code generated for the SQLite database will need to link
+      to this library.
+    '';
+    homepage = "https://www.codesynthesis.com/products/odb/";
+    changelog = "https://git.codesynthesis.com/cgit/odb/libodb-sqlite/tree/NEWS";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ andrewfield ];
+    platforms = lib.platforms.all;
+  };
+})
