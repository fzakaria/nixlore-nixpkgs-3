From: "Nazarii Bardiuk" <nazarii@bardiuk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keepassxc: use qt's wrapper
Date: Thu, 12 Sep 2019 20:47:04 +0000
Message-ID: <68615.patch.8dd6d786c348@nixpkgs.nixlore.dev>
In-Reply-To: <68615@nixpkgs.nixlore.dev>
References: <68615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68615/commits/8dd6d786c348835c1f1ae71aadc293886f59d1d9
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassx/community.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index 22e6cd2f6667..7677fb9a516a 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, makeWrapper, qttools
+{ stdenv, mkDerivation, fetchFromGitHub, cmake, qttools
 
 , curl
 , glibcLocales
@@ -30,7 +30,7 @@
 
 with stdenv.lib;
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "keepassxc";
   version = "2.4.3";
 
@@ -103,9 +103,10 @@ stdenv.mkDerivation rec {
   ++ stdenv.lib.optional withKeePassKeeShareSecure quazip
   ++ stdenv.lib.optional stdenv.isDarwin qtmacextras;
 
-  preFixup = optionalString stdenv.isDarwin ''
-    # Make it work without Qt in PATH.
+  preFixup = if stdenv.isDarwin then ''
     wrapQtApp $out/Applications/KeePassXC.app/Contents/MacOS/KeePassXC
+  '' else ''
+    wrapQtApp $out/bin/keepassxc
   '';
 
   meta = {
