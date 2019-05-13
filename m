From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: 4.6.2 -> 4.9.0
Date: Mon, 13 May 2019 12:59:20 +0000
Message-ID: <61453.patch.b741067a8e07@nixpkgs.nixlore.dev>
In-Reply-To: <61453@nixpkgs.nixlore.dev>
References: <61453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61453/commits/b741067a8e0723d761d41a3694995c6d579f2b48
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Updated qtcreator from 4.6.2 to 4.9.0
* Added myself as maintainer
* Tested on local machine. Did not test arm patch.
---
 pkgs/development/tools/qtcreator/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 1f0e8795dd6b..9a4a00072793 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -6,8 +6,8 @@
 with stdenv.lib;
 
 let
-  baseVersion = "4.6";
-  revision = "2";
+  baseVersion = "4.9";
+  revision = "0";
 in
 
 stdenv.mkDerivation rec {
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://download.qt-project.org/official_releases/qtcreator/${baseVersion}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    sha256 = "1k23i1qsw6d06sy7g0vd699rbvwv6vbw211fy0nn0705a5zndbxv";
+    sha256 = "1a76jv1nl8fqgifk9pq5sdyrsq0ba9iwz5myz1898xhvaf91kvj6";
   };
 
   buildInputs = [ qtbase qtscript qtquickcontrols qtdeclarative ];
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = https://wiki.qt.io/Category:Tools::QtCreator;
     license = "LGPL";
-    maintainers = [ maintainers.akaWolf ];
+    maintainers = [ maintainers.akaWolf maintainers.srgom ];
     platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" ];
   };
 }
