From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxfce4ui_gtk3: 4.12.1 -> 4.13.0
Date: Fri, 01 Jul 2016 23:56:46 +0000
Message-ID: <16658.patch.243198fadc0c@nixpkgs.nixlore.dev>
In-Reply-To: <16658@nixpkgs.nixlore.dev>
References: <16658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16658/commits/243198fadc0c144f7ab09c202f5aa31dcbadfe42
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/libxfce4ui.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/xfce/core/libxfce4ui.nix b/pkgs/desktops/xfce/core/libxfce4ui.nix
index 09b400cfceb8..8a2ef4919e84 100644
--- a/pkgs/desktops/xfce/core/libxfce4ui.nix
+++ b/pkgs/desktops/xfce/core/libxfce4ui.nix
@@ -4,8 +4,8 @@
 }:
 let
   p_name  = "libxfce4ui";
-  ver_maj = "4.12";
-  ver_min = "1";
+  ver_maj = if withGtk3 then "4.13" else "4.12";
+  ver_min = if withGtk3 then "0" else "1";
   inherit (stdenv.lib) optional;
 in
 stdenv.mkDerivation rec {
@@ -13,7 +13,10 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://xfce/src/xfce/${p_name}/${ver_maj}/${name}.tar.bz2";
-    sha256 = "3d619811bfbe7478bb984c16543d980cadd08586365a7bc25e59e3ca6384ff43";
+    sha256 =
+      if withGtk3
+      then "22f0b66a33945f347952249589f71618418f1e47ca847850eb0ee1bdb0c353d4"
+      else "3d619811bfbe7478bb984c16543d980cadd08586365a7bc25e59e3ca6384ff43";
   };
 
   outputs = [ "dev" "out" "docdev" ];
