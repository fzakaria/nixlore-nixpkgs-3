From: "Julien Dehos" <dehos@lisic.univ-littoral.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppdb: init at 0.3.1
Date: Wed, 24 Aug 2016 09:21:58 +0000
Message-ID: <17953.patch.c35ce4714301@nixpkgs.nixlore.dev>
In-Reply-To: <17953@nixpkgs.nixlore.dev>
References: <17953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17953/commits/c35ce4714301ed24dbd94202a70e1e9343a90974
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cppdb/default.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/cppdb/default.nix

diff --git a/pkgs/development/libraries/cppdb/default.nix b/pkgs/development/libraries/cppdb/default.nix
new file mode 100644
index 000000000000..68fcb2ba25b7
--- /dev/null
+++ b/pkgs/development/libraries/cppdb/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, cmake, sqlite, libmysql, postgresql, unixODBC }:
+
+stdenv.mkDerivation rec {
+  name = "cppdb";
+  version = "0.3.1";
+
+  src = fetchurl {
+      url = "mirror://sourceforge/cppcms/${name}-${version}.tar.bz2";
+      sha256 = "0blr1casmxickic84dxzfmn3lm7wrsl4aa2abvpq93rdfddfy3nn";
+  };
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ cmake sqlite libmysql postgresql unixODBC ];
+
+  cmakeFlags = [ "--no-warn-unused-cli" ];
+
+  meta = with stdenv.lib; {
+    homepage = "http://cppcms.com/sql/cppdb/";
+    description = "C++ Connectivity library that supports MySQL, PostgreSQL, Sqlite3 databases and generic ODBC drivers";
+    platforms = platforms.linux ;
+    license = licenses.boost;
+    maintainers = [ maintainers.juliendehos ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c68b35a56f0..bb3a71601e8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7074,6 +7074,8 @@ in
 
   ctpl = callPackage ../development/libraries/ctpl { };
 
+  cppdb = callPackage ../development/libraries/cppdb { };
+
   cpp-netlib = callPackage ../development/libraries/cpp-netlib { };
 
   cppunit = callPackage ../development/libraries/cppunit { };
