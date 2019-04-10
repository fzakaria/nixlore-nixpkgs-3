From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! deepin.udisks2-qt5: init at 0.0.1
Date: Wed, 10 Apr 2019 04:07:44 +0000
Message-ID: <59247.patch.5c0495f2010d@nixpkgs.nixlore.dev>
In-Reply-To: <59247@nixpkgs.nixlore.dev>
References: <59247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59247/commits/5c0495f2010de04148777a176d298b32222f82b2
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/udisks2-qt5/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/udisks2-qt5/default.nix b/pkgs/desktops/deepin/udisks2-qt5/default.nix
index 49874b1a48e2..f4dae7790618 100644
--- a/pkgs/desktops/deepin/udisks2-qt5/default.nix
+++ b/pkgs/desktops/deepin/udisks2-qt5/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, qmake, deepin }:
+{ stdenv, fetchFromGitHub, qmake, qtbase, pkgconfig, deepin }:
 
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
@@ -13,8 +13,12 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    qmake
     deepin.setupHook
+    qmake
+  ];
+
+  buildInputs = [
+    qtbase
   ];
 
   postPatch = ''
