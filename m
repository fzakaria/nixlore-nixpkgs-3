From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xapian-omega: move into xapian directory
Date: Sat, 03 Sep 2016 19:48:48 +0000
Message-ID: <18272.patch.8acd3960cf2b@nixpkgs.nixlore.dev>
In-Reply-To: <18272@nixpkgs.nixlore.dev>
References: <18272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18272/commits/8acd3960cf2b4b263079bf7c180fd93c3d8489f9
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/xapian/tools/omega/default.nix  | 20 +++++++++++++++++++
 pkgs/tools/misc/xapian-omega/default.nix      | 20 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 21 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/libraries/xapian/tools/omega/default.nix
 delete mode 100644 pkgs/tools/misc/xapian-omega/default.nix

diff --git a/pkgs/development/libraries/xapian/tools/omega/default.nix b/pkgs/development/libraries/xapian/tools/omega/default.nix
new file mode 100644
index 000000000000..7c64c2e90d4e
--- /dev/null
+++ b/pkgs/development/libraries/xapian/tools/omega/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, pkgconfig, xapian, perl, pcre, zlib, libmagic }:
+
+stdenv.mkDerivation rec {
+  name = "xapian-omega-${version}";
+  version = (builtins.parseDrvName xapian.name).version;
+
+  src = fetchurl {
+    url = "http://oligarchy.co.uk/xapian/${version}/xapian-omega-${version}.tar.xz";
+    sha256 = "07s341m1csk4v7mc44mqrzc1nxpnmdkji9k1cirbx6q0nlshdz0h";
+  };
+
+  buildInputs = [ pkgconfig xapian perl pcre zlib libmagic ];
+
+  meta = with stdenv.lib; {
+    description = "Indexer and CGI search front-end built on Xapian library";
+    homepage = http://xapian.org/;
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/misc/xapian-omega/default.nix b/pkgs/tools/misc/xapian-omega/default.nix
deleted file mode 100644
index 7c64c2e90d4e..000000000000
--- a/pkgs/tools/misc/xapian-omega/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, xapian, perl, pcre, zlib, libmagic }:
-
-stdenv.mkDerivation rec {
-  name = "xapian-omega-${version}";
-  version = (builtins.parseDrvName xapian.name).version;
-
-  src = fetchurl {
-    url = "http://oligarchy.co.uk/xapian/${version}/xapian-omega-${version}.tar.xz";
-    sha256 = "07s341m1csk4v7mc44mqrzc1nxpnmdkji9k1cirbx6q0nlshdz0h";
-  };
-
-  buildInputs = [ pkgconfig xapian perl pcre zlib libmagic ];
-
-  meta = with stdenv.lib; {
-    description = "Indexer and CGI search front-end built on Xapian library";
-    homepage = http://xapian.org/;
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 284b7e8148fe..724fe166263e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9803,7 +9803,7 @@ in
     sphinx = pythonPackages.sphinx;
   };
 
-  xapian-omega = callPackage ../tools/misc/xapian-omega {
+  xapian-omega = callPackage ../development/libraries/xapian/tools/omega {
     libmagic = file;
   };
 
