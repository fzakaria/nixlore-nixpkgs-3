From: "Roman Naumann" <namor@hemio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olsrd: fix top-level name and directory naming
Date: Tue, 24 May 2016 09:58:21 +0000
Message-ID: <15663.patch.0443a5a44438@nixpkgs.nixlore.dev>
In-Reply-To: <15663@nixpkgs.nixlore.dev>
References: <15663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15663/commits/0443a5a44438cd29173293673345e00c2c254d71
X-GitHub-Login: namore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/olsrd/default.nix | 24 ++++++++++++++++++++++++
 pkgs/tools/networking/oslrd/default.nix | 24 ------------------------
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 25 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/tools/networking/olsrd/default.nix
 delete mode 100644 pkgs/tools/networking/oslrd/default.nix

diff --git a/pkgs/tools/networking/olsrd/default.nix b/pkgs/tools/networking/olsrd/default.nix
new file mode 100644
index 000000000000..90f686f77ea6
--- /dev/null
+++ b/pkgs/tools/networking/olsrd/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, bison, flex }:
+
+stdenv.mkDerivation rec {
+  name = "olsrd-0.6.6.1";
+
+  src = fetchurl {
+    url = "http://www.olsr.org/releases/0.6/${name}.tar.bz2";
+    sha256 = "1fphbh9x724r83gxxrd13zv487s4svnr9jdy76h4f36xxb15pnp8";
+  };
+
+  buildInputs = [ bison flex ];
+
+  preConfigure = ''
+    makeFlags="prefix=$out ETCDIR=$out/etc"
+  '';
+
+  meta = {
+    description = "An adhoc wireless mesh routing daemon";
+    license = stdenv.lib.licenses.bsd3;
+    homepage = http://olsr.org/;
+    maintainers = with stdenv.lib.maintainers; [viric];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/tools/networking/oslrd/default.nix b/pkgs/tools/networking/oslrd/default.nix
deleted file mode 100644
index 90f686f77ea6..000000000000
--- a/pkgs/tools/networking/oslrd/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl, bison, flex }:
-
-stdenv.mkDerivation rec {
-  name = "olsrd-0.6.6.1";
-
-  src = fetchurl {
-    url = "http://www.olsr.org/releases/0.6/${name}.tar.bz2";
-    sha256 = "1fphbh9x724r83gxxrd13zv487s4svnr9jdy76h4f36xxb15pnp8";
-  };
-
-  buildInputs = [ bison flex ];
-
-  preConfigure = ''
-    makeFlags="prefix=$out ETCDIR=$out/etc"
-  '';
-
-  meta = {
-    description = "An adhoc wireless mesh routing daemon";
-    license = stdenv.lib.licenses.bsd3;
-    homepage = http://olsr.org/;
-    maintainers = with stdenv.lib.maintainers; [viric];
-    platforms = with stdenv.lib.platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19b389a633fc..dee8012dc510 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2744,7 +2744,7 @@ in
     libpng = libpng12;
   };
 
-  oslrd = callPackage ../tools/networking/oslrd { };
+  olsrd = callPackage ../tools/networking/olsrd { };
 
   ossec = callPackage ../tools/security/ossec {};
 
