From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-sqldiff: init at 3.30.0
Date: Mon, 16 Dec 2019 18:55:11 +0000
Message-ID: <75784.patch.ea4e322199f7@nixpkgs.nixlore.dev>
In-Reply-To: <75784@nixpkgs.nixlore.dev>
References: <75784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75784/commits/ea4e322199f782cd8d76d3aae89da57f22f9eeeb
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for comparing sqlite databases, included in sqlite source.

Following same packaging conventions as sqlite-analyzer.
---
 pkgs/development/libraries/sqlite/default.nix |  2 +-
 pkgs/development/libraries/sqlite/sqldiff.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/sqlite/sqldiff.nix

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 529b3ba9e71f..a2b2a6dc9139 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   pname = "sqlite";
   version = "3.30.0";
 
-  # NB! Make sure to update analyzer.nix src (in the same directory).
+  # NB! Make sure to update analyzer.nix and sqldiff.nix src (in the same directory).
   src = fetchurl {
     url = "https://sqlite.org/2019/sqlite-autoconf-${archiveVersion version}.tar.gz";
     sha256 = "0n7w839y55dc3qqf2zv8xk6238cc6mpx24q4w5amwic7g96cza70";
diff --git a/pkgs/development/libraries/sqlite/sqldiff.nix b/pkgs/development/libraries/sqlite/sqldiff.nix
new file mode 100644
index 000000000000..969d683f618f
--- /dev/null
+++ b/pkgs/development/libraries/sqlite/sqldiff.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, unzip, sqlite, tcl }:
+
+let
+  archiveVersion = import ./archive-version.nix stdenv.lib;
+in
+
+stdenv.mkDerivation rec {
+  pname = "sqlite-sqldiff";
+  version = "3.30.0";
+
+  src = assert version == sqlite.version; fetchurl {
+    url = "https://sqlite.org/2019/sqlite-src-${archiveVersion version}.zip";
+    sha256 = "0d4i87q0f618pmrgax0mr5x7m8bywikrwjvixag3biyhgl5rx7fd";
+  };
+
+  nativeBuildInputs = [ unzip tcl ];
+
+  makeFlags = [ "sqldiff" ];
+
+  installPhase = "install -Dt $out/bin sqldiff";
+
+  meta = with stdenv.lib; {
+    description = "A tool that compares SQLite databases";
+    downloadPage = http://sqlite.org/download.html;
+    homepage = https://www.sqlite.org;
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ chaduffy ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c610ae03b32..bc9cb791d9d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14134,6 +14134,8 @@ in
 
   sqlite-analyzer = lowPrio (callPackage ../development/libraries/sqlite/analyzer.nix { });
 
+  sqlite-sqldiff = lowPrio (callPackage ../development/libraries/sqlite/sqldiff.nix { });
+
   sqlar = callPackage ../development/libraries/sqlite/sqlar.nix { };
 
   sqlite-interactive = appendToName "interactive" (sqlite.override { interactive = true; }).bin;
