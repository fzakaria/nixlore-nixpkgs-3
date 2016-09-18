From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] tdelibs (tde): init at 14.0.3
Date: Sun, 18 Sep 2016 02:15:37 +0000
Message-ID: <18715.patch.adcc0fd8b7a4@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/adcc0fd8b7a4d727f085c20a6f507e4677b6dab0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/tde/R14/default.nix             |  1 +
 .../0001-fix-kdoctools-configurechecks.patch  | 12 ++++++
 .../tde/R14/dependencies/tdelibs/default.nix  | 38 +++++++++++++++++++
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/desktops/tde/R14/dependencies/tdelibs/0001-fix-kdoctools-configurechecks.patch
 create mode 100644 pkgs/desktops/tde/R14/dependencies/tdelibs/default.nix

diff --git a/pkgs/desktops/tde/R14/default.nix b/pkgs/desktops/tde/R14/default.nix
index e683330ff9e6..7d69ab43f4a2 100644
--- a/pkgs/desktops/tde/R14/default.nix
+++ b/pkgs/desktops/tde/R14/default.nix
@@ -14,4 +14,5 @@ rec {
   libart-lgpl = callPackage ./dependencies/libart-lgpl { };
   tqca-tls = callPackage ./dependencies/tqca-tls { };
   avahi-tqt =  callPackage ./dependencies/avahi-tqt { };
+  tdelibs =  callPackage ./dependencies/tdelibs { openssl = pkgs.libressl; };
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/tdelibs/0001-fix-kdoctools-configurechecks.patch b/pkgs/desktops/tde/R14/dependencies/tdelibs/0001-fix-kdoctools-configurechecks.patch
new file mode 100644
index 000000000000..ae772189342a
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/tdelibs/0001-fix-kdoctools-configurechecks.patch
@@ -0,0 +1,12 @@
+diff -Naur tdelibs/kdoctools/ConfigureChecks.cmake tdelibs-new/kdoctools/ConfigureChecks.cmake
+--- tdelibs/kdoctools/ConfigureChecks.cmake	2015-09-22 23:31:21.000000000 -0300
++++ tdelibs-new/kdoctools/ConfigureChecks.cmake	2017-02-04 19:08:12.846341516 -0200
+@@ -29,7 +29,7 @@
+   COMMAND ${UPDATE_SCRIPT}
+   RESULT_VARIABLE _result
+   OUTPUT_STRIP_TRAILING_WHITESPACE )
+-if( _result )
++if( NOT _result )
+   tde_message_fatal( "Unable to update ${ENTITIES_FILE}!\n " )
+ else( )
+   message( STATUS "Updated as follows:" )
diff --git a/pkgs/desktops/tde/R14/dependencies/tdelibs/default.nix b/pkgs/desktops/tde/R14/dependencies/tdelibs/default.nix
new file mode 100644
index 000000000000..4a61dd9980cc
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/tdelibs/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchurl, pkgconfig, cmake
+, aspell, hspell, jasper, cups, libidn
+, openexr, pcre , libutempter, libxslt
+, libxml2, glib, openssl
+, libudev # not detected in the configure phase
+, file # libmagic
+, xorg, tde }:
+
+stdenv.mkDerivation rec{
+
+  name = "tdelibs-${version}";
+  version = "${majorVer}.${minorVer}";
+  majorVer = "R14";
+  minorVer = "0.3";
+
+  src = fetchurl {
+    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
+    sha256 = "18yxw4q87zm2wxxpmchals89iqj2ppkc1wjb0vd0pmwlblb7nygz";
+  };
+
+  patches = [ ./0001-fix-kdoctools-configurechecks.patch ];
+
+  nativeBuildInputs = [ pkgconfig cmake ];
+
+  buildInputs =
+  [ aspell hspell jasper cups libxml2 libxslt libidn openexr
+    pcre libutempter file glib openssl libudev
+    xorg.iceauth xorg.libXtst xorg.libXrandr xorg.libXcomposite
+    tde.tqtinterface tde.arts tde.libart-lgpl tde.dbus-tqt ];
+
+  meta = with stdenv.lib;{
+    description = "TDE Libraries";
+    homepage = http://www.trinitydesktop.org;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.linux;
+  };
+}
