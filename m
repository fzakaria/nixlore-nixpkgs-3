From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhangul, nabi: input method library and tool for korean
Date: Mon, 07 Sep 2015 05:49:08 +0000
Message-ID: <9689.patch.ebe8ed825b7d@nixpkgs.nixlore.dev>
In-Reply-To: <9689@nixpkgs.nixlore.dev>
References: <9689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9689/commits/ebe8ed825b7d5b4b484970405b29c6bd71bd7cb8
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libhangul/default.nix           | 20 +++++++++++++++++++
 pkgs/tools/inputmethods/nabi/default.nix      | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/libraries/libhangul/default.nix
 create mode 100644 pkgs/tools/inputmethods/nabi/default.nix

diff --git a/pkgs/development/libraries/libhangul/default.nix b/pkgs/development/libraries/libhangul/default.nix
new file mode 100644
index 000000000000..b33ddb9e6936
--- /dev/null
+++ b/pkgs/development/libraries/libhangul/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation {
+  name = "libhangul-0.1.0";
+
+  src = fetchurl {
+    url = "https://libhangul.googlecode.com/files/libhangul-0.1.0.tar.gz";
+    sha256 = "0ni9b0v70wkm0116na7ghv03pgxsfpfszhgyj3hld3bxamfal1ar";
+  };
+
+  buildInputs = [ ];
+
+  meta = {
+    description = "Core algorithm library for Korean input routines";
+    homepage = https://code.google.com/p/libhangul;
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = [ stdenv.lib.maintainers.ianwookim ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/nabi/default.nix b/pkgs/tools/inputmethods/nabi/default.nix
new file mode 100644
index 000000000000..bac638dd249e
--- /dev/null
+++ b/pkgs/tools/inputmethods/nabi/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, pkgconfig, gtk, libhangul }:
+
+stdenv.mkDerivation {
+  name = "nabi-1.0.0";
+
+  src = fetchurl {
+    url = "http://nabi.googlecode.com/files/nabi-1.0.0.tar.gz";
+    sha256 = "0craa24pw7b70sh253arv9bg9sy4q3mhsjwfss3bnv5nf0xwnncw";
+  };
+
+  buildInputs = [ gtk libhangul pkgconfig ];
+
+  meta = {
+    description = "The Easy Hangul XIM";
+    homepage = https://code.google.com/p/nabi;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.ianwookim ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e373f8e64b3d..62fa2402bf88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2331,6 +2331,8 @@ let
 
   mysql2pgsql = callPackage ../tools/misc/mysql2pgsql { };
 
+  nabi = callPackage ../tools/inputmethods/nabi { };
+
   namazu = callPackage ../tools/text/namazu { };
 
   nbd = callPackage ../tools/networking/nbd { };
@@ -7065,6 +7067,8 @@ let
     inherit (perlPackages) libintlperl GetoptLong SysVirt;
   };
 
+  libhangul = callPackage ../development/libraries/libhangul { };
+
   libharu = callPackage ../development/libraries/libharu { };
 
   libHX = callPackage ../development/libraries/libHX { };
