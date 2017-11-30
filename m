From: "Yell0w Ghost" <34014106+yellowgh0st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xfce.xfdesktop: appending bug fix
Date: Thu, 30 Nov 2017 13:17:43 +0000
Message-ID: <32204.patch.44c4f996cc4c@nixpkgs.nixlore.dev>
In-Reply-To: <32204@nixpkgs.nixlore.dev>
References: <32204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32204/commits/44c4f996cc4c574cbc63304dd550a2f26238a959
X-GitHub-Login: yellowgh0st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contains Bug #12832 fix which solves issue with gtk 2.24.31 regression - grayed out folders in wallpaper choose dialog
---
 pkgs/desktops/xfce/core/xfdesktop.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/xfdesktop.nix b/pkgs/desktops/xfce/core/xfdesktop.nix
index 8802862eddde..f84bb40426f8 100644
--- a/pkgs/desktops/xfce/core/xfdesktop.nix
+++ b/pkgs/desktops/xfce/core/xfdesktop.nix
@@ -19,6 +19,13 @@ stdenv.mkDerivation rec {
       libglade xfce4panel thunar exo garcon libnotify hicolor_icon_theme
     ];
 
+  patches =
+    [
+      (fetchurl {
+      url = https://git.xfce.org/users/eric/xfdesktop/patch/?id=cc311b61b82b7510a3a6cb0952d3a331e3551e05;
+      sha256 = "0wil8533v0hag5b6vn5qjx7nlw9h643idzbkjdxd910483la94vz";})
+    ];
+
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
@@ -29,4 +36,3 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.eelco ];
   };
 }
-
