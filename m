From: "Neil Mayhew" <neil_mayhew@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ufraw: Patch for exiv2-0.27.1
Date: Fri, 05 Jul 2019 20:35:38 +0000
Message-ID: <64353.patch.cc49c9694728@nixpkgs.nixlore.dev>
In-Reply-To: <64353@nixpkgs.nixlore.dev>
References: <64353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64353/commits/cc49c96947288f2152dd3b1fba778a6d45ad19fa
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Change-use-of-header-files.patch     | 30 +++++++++++++++++++
 .../ufraw/0002-Use-symbolic-error-code.patch  | 26 ++++++++++++++++
 pkgs/applications/graphics/ufraw/default.nix  |  4 +++
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/applications/graphics/ufraw/0001-Change-use-of-header-files.patch
 create mode 100644 pkgs/applications/graphics/ufraw/0002-Use-symbolic-error-code.patch

diff --git a/pkgs/applications/graphics/ufraw/0001-Change-use-of-header-files.patch b/pkgs/applications/graphics/ufraw/0001-Change-use-of-header-files.patch
new file mode 100644
index 000000000000..64cf17672663
--- /dev/null
+++ b/pkgs/applications/graphics/ufraw/0001-Change-use-of-header-files.patch
@@ -0,0 +1,30 @@
+From a9fc8b39010640fd8e931e8d635160430ade57bc Mon Sep 17 00:00:00 2001
+From: Neil Mayhew <neil_mayhew@users.sourceforge.net>
+Date: Fri, 5 Jul 2019 13:08:18 -0600
+Subject: [PATCH 1/2] Change use of header files to follow best practices
+Content-Type: text/plain; charset=utf-8
+
+This also fixes build errors after recent changes to dependencies
+---
+ ufraw_exiv2.cc | 5 ++---
+ 1 file changed, 2 insertions(+), 3 deletions(-)
+
+diff --git a/ufraw_exiv2.cc b/ufraw_exiv2.cc
+index f03011b..9a6ec86 100644
+--- a/ufraw_exiv2.cc
++++ b/ufraw_exiv2.cc
+@@ -15,9 +15,8 @@
+ #include "ufraw.h"
+ 
+ #ifdef HAVE_EXIV2
+-#include <exiv2/image.hpp>
+-#include <exiv2/easyaccess.hpp>
+-#include <exiv2/exif.hpp>
++#include <exiv2/exiv2.hpp>
++#include <iostream>
+ #include <sstream>
+ #include <cassert>
+ 
+-- 
+2.22.0
+
diff --git a/pkgs/applications/graphics/ufraw/0002-Use-symbolic-error-code.patch b/pkgs/applications/graphics/ufraw/0002-Use-symbolic-error-code.patch
new file mode 100644
index 000000000000..1859ca702adc
--- /dev/null
+++ b/pkgs/applications/graphics/ufraw/0002-Use-symbolic-error-code.patch
@@ -0,0 +1,26 @@
+From b85e03dd607fb697f69eb9afb044924f046f9eb3 Mon Sep 17 00:00:00 2001
+From: Neil Mayhew <neil_mayhew@users.sourceforge.net>
+Date: Fri, 5 Jul 2019 13:08:35 -0600
+Subject: [PATCH 2/2] Use symbolic error code
+Content-Type: text/plain; charset=utf-8
+
+---
+ ufraw_exiv2.cc | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/ufraw_exiv2.cc b/ufraw_exiv2.cc
+index 9a6ec86..5958b3d 100644
+--- a/ufraw_exiv2.cc
++++ b/ufraw_exiv2.cc
+@@ -66,7 +66,7 @@ extern "C" int ufraw_exif_read_input(ufraw_data *uf)
+         if (exifData.empty()) {
+             std::string error(uf->filename);
+             error += ": No Exif data found in the file";
+-            throw Exiv2::Error(1, error);
++            throw Exiv2::Error(Exiv2::kerErrorMessage, error);
+         }
+ 
+         /* List of tag names taken from exiv2's printSummary() in actions.cpp */
+-- 
+2.22.0
+
diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
index 50cd9485a3e8..520ac20ca487 100644
--- a/pkgs/applications/graphics/ufraw/default.nix
+++ b/pkgs/applications/graphics/ufraw/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
     gtk2 gtkimageview bzip2 zlib
     libjpeg libtiff cfitsio exiv2 lcms2 lensfun
   ] ++ stdenv.lib.optional withGimpPlugin gimp;
+  patches = [
+    ./0001-Change-use-of-header-files.patch # Needed for exiv2 0.27.1
+    ./0002-Use-symbolic-error-code.patch    # Needed for exiv2 0.27.1
+  ];
 
   configureFlags = [
     "--enable-extras"
