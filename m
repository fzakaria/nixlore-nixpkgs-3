From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] exiv2: enable docs and po
Date: Wed, 22 May 2019 03:40:50 +0000
Message-ID: <61853.patch.91a3b41967e1@nixpkgs.nixlore.dev>
In-Reply-To: <61853@nixpkgs.nixlore.dev>
References: <61853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61853/commits/91a3b41967e1ef368d123303342d3c42d857a38f
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also multiout man
---
 pkgs/development/libraries/exiv2/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
index c37bacefcabb..9b05165e1b2b 100644
--- a/pkgs/development/libraries/exiv2/default.nix
+++ b/pkgs/development/libraries/exiv2/default.nix
@@ -7,6 +7,9 @@
 , libxml2
 , python3
 , gettext
+, doxygen
+, graphviz
+, libxslt
 }:
 
 stdenv.mkDerivation rec {
@@ -25,11 +28,19 @@ stdenv.mkDerivation rec {
     ./fix-cmake.patch
   ];
 
-  outputs = [ "out" "dev" ];
+  cmakeFlags = [
+    "-DEXIV2_BUILD_PO=ON"
+    "-DEXIV2_BUILD_DOC=ON"
+  ];
+
+  outputs = [ "out" "dev" "doc" "man" ];
 
   nativeBuildInputs = [
     cmake
+    doxygen
     gettext
+    graphviz
+    libxslt
   ];
 
   propagatedBuildInputs = [
@@ -43,6 +54,10 @@ stdenv.mkDerivation rec {
     which
   ];
 
+  buildFlags = [
+    "doc"
+  ];
+
   doCheck = stdenv.isLinux;
 
   # Test setup found by inspecting ${src}/.travis/run.sh; problems without cmake.
