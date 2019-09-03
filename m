From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucash: fix build issue with newer CMake
Date: Tue, 03 Sep 2019 11:50:28 +0000
Message-ID: <68003.patch.7cda720326b4@nixpkgs.nixlore.dev>
In-Reply-To: <68003@nixpkgs.nixlore.dev>
References: <68003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68003/commits/7cda720326b4620ae25accb56abce471704d8fc2
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/gnucash/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
index d3ab02fabd3f..2bb6c54e2c57 100644
--- a/pkgs/applications/office/gnucash/default.nix
+++ b/pkgs/applications/office/gnucash/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, pkgconfig, makeWrapper, cmake, gtest
+{ fetchurl, fetchpatch, stdenv, pkgconfig, makeWrapper, cmake, gtest
 , boost, icu, libxml2, libxslt, gettext, swig, isocodes, gtk3, glibcLocales
 , webkitgtk, dconf, hicolor-icon-theme, libofx, aqbanking, gwenhywfar, libdbi
 , libdbiDrivers, guile, perl, perlPackages
@@ -41,6 +41,15 @@ stdenv.mkDerivation rec {
     perlWrapper perl
   ] ++ (with perlPackages; [ FinanceQuote DateManip ]);
 
+  # Included in the maint branch, apparently required by newer CMake
+  patches = [
+    (fetchpatch {
+      name = "fix-cmake-failure.patch";
+      url = "https://github.com/Gnucash/gnucash/commit/ce6c3c22a15102341ca41ddba2a46ea7daf63f17.patch";
+      sha256 = "0h8h8klq5gpsnhw86yyzc2rx21kn5vn12mwiz9amn52s0zzp459b";
+    })
+  ];
+
   propagatedUserEnvPkgs = [ dconf ];
 
   # glib-2.58 deprecrated g_type_class_add_private
