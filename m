From: "0bobthejanitor" <0bobthejanitor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libqmlbind: refactor buildInputs Using qt5 instead of qt57.
Date: Mon, 06 Mar 2017 03:18:02 +0000
Message-ID: <23547.patch.de8901a85fcf@nixpkgs.nixlore.dev>
In-Reply-To: <23547@nixpkgs.nixlore.dev>
References: <23547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23547/commits/de8901a85fcf864b9c5e8e1df6251dde2ce3f1bb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libqmlbind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libqmlbind/default.nix b/pkgs/development/libraries/libqmlbind/default.nix
index 8e1c53a63030..3c8572f6e8fa 100644
--- a/pkgs/development/libraries/libqmlbind/default.nix
+++ b/pkgs/development/libraries/libqmlbind/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, doxygen, libxml2, qt57 }:
+{ stdenv, fetchgit, doxygen, libxml2, qt5 }:
 
 stdenv.mkDerivation rec {
   name = "libqmlbind-${version}";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ doxygen ];
-  buildInputs = [ libxml2 qt57.full ];
+  buildInputs = [ libxml2 qt5.full ];
 
   preBuild = ''
     doxygen Doxyfile
