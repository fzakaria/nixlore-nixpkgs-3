From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scim: 0.1.9 -> 0.2.1 (sc-im)
Date: Sat, 30 Jan 2016 15:11:49 +0000
Message-ID: <12698.patch.72c7b1af7f3b@nixpkgs.nixlore.dev>
In-Reply-To: <12698@nixpkgs.nixlore.dev>
References: <12698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12698/commits/72c7b1af7f3b87dd8185ab9fef244a3f9b6bcf4d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move derivation definition to "sc-im", as project was renamed.
Also change the license to BSD, which is what what-license.com
detechted.
---
 pkgs/applications/misc/sc-im/default.nix | 39 ++++++++++++++++++++++
 pkgs/applications/misc/scim/default.nix  | 42 ------------------------
 pkgs/top-level/all-packages.nix          |  2 +-
 3 files changed, 40 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/applications/misc/sc-im/default.nix
 delete mode 100644 pkgs/applications/misc/scim/default.nix

diff --git a/pkgs/applications/misc/sc-im/default.nix b/pkgs/applications/misc/sc-im/default.nix
new file mode 100644
index 000000000000..29f347522fa4
--- /dev/null
+++ b/pkgs/applications/misc/sc-im/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, yacc, ncurses, libxml2 }:
+
+let
+  version = "0.2.1";
+in
+stdenv.mkDerivation rec {
+
+  name = "sc-im-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/andmarti1424/sc-im/archive/v${version}.tar.gz";
+    sha256 = "08yks8grj5w434r81dy2knzbdhdnkc23r0d9v848mcl706xnjl6j";
+  };
+
+  buildInputs = [ yacc ncurses libxml2 ];
+
+  buildPhase = ''
+    cd src
+
+    sed "s,prefix=/usr,prefix=$out," Makefile
+    sed "s,-I/usr/include/libxml2,-I$libxml2," Makefile
+
+    make
+    export DESTDIR=$out
+  '';
+
+  installPhase = ''
+    make install prefix=
+  '';
+
+  meta = {
+    homepage = "https://github.com/andmarti1424/sc-im";
+    description = "SC-IM - Spreadsheet Calculator Improvised - SC fork";
+    license = stdenv.lib.licenses.bsdOriginal;
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+    platforms = with stdenv.lib.platforms; linux; # Cannot test others
+  };
+
+}
diff --git a/pkgs/applications/misc/scim/default.nix b/pkgs/applications/misc/scim/default.nix
deleted file mode 100644
index 0014784abd12..000000000000
--- a/pkgs/applications/misc/scim/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ stdenv, fetchurl, yacc, ncurses, libxml2 }:
-
-let
-  version = "0.1.9";
-in
-stdenv.mkDerivation rec {
-
-  name = "scim-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/andmarti1424/sc-im/archive/v${version}.tar.gz";
-    sha256 = "00rjz344acw0bxv78x1w9jz8snl9lb9qhr9z22phxinidnd3vaaz";
-  };
-
-  buildInputs = [ yacc ncurses libxml2 ];
-
-  buildPhase = ''
-    cd src
-
-    sed "s,prefix=/usr,prefix=$out," Makefile
-    sed "s,-I/usr/include/libxml2,-I$libxml2," Makefile
-
-    make
-    export DESTDIR=$out
-  '';
-
-  installPhase = ''
-    make install prefix=
-  '';
-
-  meta = {
-    homepage = "https://github.com/andmarti1424/scim";
-    description = "SCIM - Spreadsheet Calculator Improvised - SC fork";
-    license = {
-      fullName = "SCIM License";
-      url = "https://github.com/andmarti1424/scim/raw/master/LICENSE";
-    };
-    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
-    platforms = with stdenv.lib.platforms; linux; # Cannot test others
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 905b4c18e8a4..fb376112959c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13150,7 +13150,7 @@ let
     boost = boost155;
   };
 
-  sc-im = callPackage ../applications/misc/scim { };
+  sc-im = callPackage ../applications/misc/sc-im { };
 
   scite = callPackage ../applications/editors/scite { };
 
