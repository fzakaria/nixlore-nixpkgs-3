From: "James Fisher" <jameshfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Package sqliteman
Date: Sat, 01 Mar 2014 15:10:01 +0000
Message-ID: <1859.patch.a69213b0fd1c@nixpkgs.nixlore.dev>
In-Reply-To: <1859@nixpkgs.nixlore.dev>
References: <1859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1859/commits/a69213b0fd1c30c0fdeded0867e3c7d702d9afe4
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes NixOS/nixpkgs/#1799
---
 pkgs/applications/misc/sqliteman/default.nix | 27 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/misc/sqliteman/default.nix

diff --git a/pkgs/applications/misc/sqliteman/default.nix b/pkgs/applications/misc/sqliteman/default.nix
new file mode 100644
index 000000000000..c4f8c64af91a
--- /dev/null
+++ b/pkgs/applications/misc/sqliteman/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, qt4, cmake }:
+
+stdenv.mkDerivation rec {
+  name = "sqliteman-${version}";
+  version = "1.2.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/sqliteman/sqliteman/${version}/sqliteman-${version}.tar.bz2";
+    md5 = "c8197428739bcd86deaafa8ef267e3cb";
+  };
+
+  buildInputs = [ cmake qt4 ];
+
+  cmakeFlags = [ "-DWANT_INTERNAL_QSCINTILLA=1" ];
+
+  meta = {
+    description = "GUI tool for SQLite3";
+    longDescription = ''
+      The perfect tool for tuning SQL statements, managing tables, views, and
+      triggers; administrating the database space, and getting index statistics.
+    '';
+    homepage    = "http://sqliteman.com/";
+    license     = "GPLv2";
+
+    inherit (qt4.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e0b9b1b4ade..73d9d7917b4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10327,6 +10327,8 @@ let
 
   streamripper = callPackage ../applications/audio/streamripper { };
 
+  sqliteman = callPackage ../applications/misc/sqliteman { };
+
   tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
 
   tex4ht = callPackage ../tools/typesetting/tex/tex4ht { };
