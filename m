From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] imlib2: Fix license, remove global with
Date: Thu, 30 Jan 2020 20:53:15 +0000
Message-ID: <78914.patch.f24da7d026f1@nixpkgs.nixlore.dev>
In-Reply-To: <78914@nixpkgs.nixlore.dev>
References: <78914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78914/commits/f24da7d026f192fdac1ef166cfc7b9c93aaa3d03
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/imlib2/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/imlib2/default.nix b/pkgs/development/libraries/imlib2/default.nix
index 9fb15ae01bc1..ef535bbd86e8 100644
--- a/pkgs/development/libraries/imlib2/default.nix
+++ b/pkgs/development/libraries/imlib2/default.nix
@@ -2,8 +2,9 @@
 , freetype, libid3tag
 , x11Support ? true, xlibsWrapper ? null }:
 
-with stdenv.lib;
-
+let
+  inherit (stdenv.lib) optional;
+in
 stdenv.mkDerivation rec {
   pname = "imlib2";
   version = "1.6.1";
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
     moveToOutput bin/imlib2-config "$dev"
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Image manipulation library";
 
     longDescription = ''
@@ -47,8 +48,8 @@ stdenv.mkDerivation rec {
       easily, without sacrificing speed.
     '';
 
-    homepage = http://docs.enlightenment.org/api/imlib2/html;
-    license = licenses.free;
+    homepage = "https://docs.enlightenment.org/api/imlib2/html";
+    license = licenses.mit;
     platforms = platforms.unix;
     maintainers = with maintainers; [ spwhitt ];
   };
