From: "archer-65" <mario.liguori.056@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongoc_2: init at 2.6.1
Date: Mon, 26 May 2025 19:46:13 +0000
Message-ID: <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
In-Reply-To: <411219@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219/commits/b3c4e5ac74820239f7d127a0c149f53bd4b7a4a6
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongoc/2.nix       |  6 +++
 pkgs/by-name/mo/mongoc/generic.nix | 70 ++++++++++++++++++++++++++++++
 pkgs/by-name/mo/mongoc/package.nix | 62 ++------------------------
 pkgs/top-level/all-packages.nix    |  2 +
 4 files changed, 82 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/mo/mongoc/2.nix
 create mode 100644 pkgs/by-name/mo/mongoc/generic.nix

diff --git a/pkgs/by-name/mo/mongoc/2.nix b/pkgs/by-name/mo/mongoc/2.nix
new file mode 100644
index 000000000000..10068ac3f7db
--- /dev/null
+++ b/pkgs/by-name/mo/mongoc/2.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+
+callPackage ./generic.nix {
+  version = "2.6.1";
+  hash = "sha256-TGuRtAb9kOlJH3rWuTcF8ZXiSgZoU/4pwJCFjsEitco=";
+}
diff --git a/pkgs/by-name/mo/mongoc/generic.nix b/pkgs/by-name/mo/mongoc/generic.nix
new file mode 100644
index 000000000000..f35e5e314d67
--- /dev/null
+++ b/pkgs/by-name/mo/mongoc/generic.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  openssl,
+  zlib,
+  zstd,
+  icu,
+  cyrus_sasl,
+  snappy,
+  nix-update-script,
+  version,
+  hash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mongoc";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = "mongo-c-driver";
+    tag = finalAttrs.version;
+    inherit hash;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+    zstd
+    icu
+    cyrus_sasl
+    snappy
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_VERSION=${finalAttrs.version}"
+    "-DENABLE_UNINSTALL=OFF"
+    "-DENABLE_AUTOMATIC_INIT_AND_CLEANUP=OFF"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  # remove forbidden reference to $TMPDIR
+  preFixup = ''
+    rm -r src/{libmongoc,libbson}
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Official C client library for MongoDB";
+    homepage = "http://mongoc.org";
+    license = lib.licenses.asl20;
+    mainProgram = "mongoc-stat";
+    maintainers = with lib.maintainers; [ archer-65 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/mo/mongoc/package.nix b/pkgs/by-name/mo/mongoc/package.nix
index b5f1754a4a29..3113ec787565 100644
--- a/pkgs/by-name/mo/mongoc/package.nix
+++ b/pkgs/by-name/mo/mongoc/package.nix
@@ -1,60 +1,6 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  openssl,
-  zlib,
-  zstd,
-  icu,
-  cyrus_sasl,
-  snappy,
-}:
+{ callPackage }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mongoc";
+callPackage ./generic.nix {
   version = "1.30.9";
-
-  src = fetchFromGitHub {
-    owner = "mongodb";
-    repo = "mongo-c-driver";
-    tag = finalAttrs.version;
-    hash = "sha256-5msXPEt4a/Q/LDSowf2Eu2HD7ktrTrB9Adi/PtPIs5o=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-    zlib
-    zstd
-    icu
-    cyrus_sasl
-    snappy
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_VERSION=${finalAttrs.version}"
-    "-DENABLE_UNINSTALL=OFF"
-    "-DENABLE_AUTOMATIC_INIT_AND_CLEANUP=OFF"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ];
-
-  # remove forbidden reference to $TMPDIR
-  preFixup = ''
-    rm -rf src/{libmongoc,libbson}
-  '';
-
-  meta = {
-    description = "Official C client library for MongoDB";
-    homepage = "http://mongoc.org";
-    license = lib.licenses.asl20;
-    mainProgram = "mongoc-stat";
-    maintainers = with lib.maintainers; [ archer-65 ];
-    platforms = lib.platforms.all;
-  };
-})
+  hash = "sha256-5msXPEt4a/Q/LDSowf2Eu2HD7ktrTrB9Adi/PtPIs5o=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed611ebcb855..f46a9723605e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6830,6 +6830,8 @@ with pkgs;
   mariadb = mariadb_114;
   mariadb-embedded = mariadb.override { withEmbedded = true; };
 
+  mongoc_2 = callPackage ../by-name/mo/mongoc/2.nix { };
+
   mongodb = hiPrio mongodb-7_0;
 
   mongodb-7_0 = callPackage ../servers/nosql/mongodb/7.0.nix {
