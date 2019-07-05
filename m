From: "Neil Mayhew" <neil_mayhew@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gimpPlugins: Patch gimplensfun for exiv2-0.27.1
Date: Fri, 05 Jul 2019 20:35:39 +0000
Message-ID: <64353.patch.57d8a94388c8@nixpkgs.nixlore.dev>
In-Reply-To: <64353@nixpkgs.nixlore.dev>
References: <64353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64353/commits/57d8a94388c83b48cdce59285352e61360e03c5d
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/gimp/plugins/default.nix         |  3 +++
 .../patches/lensfun-Fix-header-files.patch    | 27 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/graphics/gimp/plugins/patches/lensfun-Fix-header-files.patch

diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 1787b1d9e7fc..3a7eb7343be7 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -168,6 +168,9 @@ stdenv.lib.makeScope pkgs.newScope (self: with self; {
     };
 
     buildInputs = with pkgs; [ lensfun exiv2 ];
+    patches = [
+      ./patches/lensfun-Fix-header-files.patch # Needed for exiv2 0.27.1
+    ];
 
     installPhase = "
       installPlugins gimp-lensfun
diff --git a/pkgs/applications/graphics/gimp/plugins/patches/lensfun-Fix-header-files.patch b/pkgs/applications/graphics/gimp/plugins/patches/lensfun-Fix-header-files.patch
new file mode 100644
index 000000000000..0de8eb212da9
--- /dev/null
+++ b/pkgs/applications/graphics/gimp/plugins/patches/lensfun-Fix-header-files.patch
@@ -0,0 +1,27 @@
+From e9b550d563bf6f1cf8296df2c175ed16c133478f Mon Sep 17 00:00:00 2001
+From: Neil Mayhew <neil_mayhew@users.sourceforge.net>
+Date: Fri, 5 Jul 2019 13:37:39 -0600
+Subject: [PATCH] Change use of exiv2 header files to follow best practices
+Content-Type: text/plain; charset=utf-8
+
+---
+ src/gimplensfun.cpp | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/src/gimplensfun.cpp b/src/gimplensfun.cpp
+index da2a94c..2fe1284 100644
+--- a/src/gimplensfun.cpp
++++ b/src/gimplensfun.cpp
+@@ -31,8 +31,7 @@
+ #include <libgimp/gimp.h>
+ #include <libgimp/gimpui.h>
+ 
+-#include <exiv2/image.hpp>
+-#include <exiv2/exif.hpp>
++#include <exiv2/exiv2.hpp>
+ 
+ #define VERSIONSTR "0.2.5-dev"
+ 
+-- 
+2.22.0
+
