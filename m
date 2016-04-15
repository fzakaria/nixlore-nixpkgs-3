From: "obadz" <git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt4: built with -no-exceptions (and without -xmlpatterns)
Date: Fri, 15 Apr 2016 22:26:21 +0000
Message-ID: <14751.patch.9337e2d3215b@nixpkgs.nixlore.dev>
In-Reply-To: <14751@nixpkgs.nixlore.dev>
References: <14751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14751/commits/9337e2d3215b86f3db95c470c2bb6f4796762893
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should help with #14234
---
 pkgs/development/libraries/qt-4.x/4.8/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix                   | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index 788fb8741402..d6bad4d4c686 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -11,6 +11,7 @@
 , docs ? false
 , examples ? false
 , demos ? false
+, xmlpatterns ? true
 }:
 
 with stdenv.lib;
@@ -105,7 +106,7 @@ stdenv.mkDerivation rec {
 
       ${if mysql != null then "-plugin" else "-no"}-sql-mysql -system-sqlite
 
-      -exceptions -xmlpatterns
+      ${if xmlpatterns then "-exceptions -xmlpatterns" else "-no-exceptions"}
 
       -make libs -make tools -make translations
       -${if demos then "" else "no"}make demos
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 016cf5e97533..ac06061c73a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13730,7 +13730,7 @@ in
   siproxd = callPackage ../applications/networking/siproxd { };
 
   skype = callPackage_i686 ../applications/networking/instant-messengers/skype {
-    qt4 = pkgsi686Linux.qt4_clang;
+    qt4 = pkgsi686Linux.qt4.override { xmlpatterns = false; };
   };
 
   skype4pidgin = callPackage ../applications/networking/instant-messengers/pidgin-plugins/skype4pidgin { };
