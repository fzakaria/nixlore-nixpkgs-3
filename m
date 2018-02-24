From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] maia-icon-theme: use CMake (build from source)
Date: Sat, 24 Feb 2018 11:52:26 +0000
Message-ID: <35466.patch.0765f0528d2e@nixpkgs.nixlore.dev>
In-Reply-To: <35466@nixpkgs.nixlore.dev>
References: <35466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35466/commits/0765f0528d2e416bab4504f7e7cc7c250eec6452
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not add GTK icon cache due to the following error:

  gtk-update-icon-cache: The generated cache was invalid.
---
 pkgs/data/icons/maia-icon-theme/default.nix | 22 ++++++++++-----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/data/icons/maia-icon-theme/default.nix b/pkgs/data/icons/maia-icon-theme/default.nix
index f4f81f8de8be..82aafca11f4f 100644
--- a/pkgs/data/icons/maia-icon-theme/default.nix
+++ b/pkgs/data/icons/maia-icon-theme/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, cmake, extra-cmake-modules, gtk3, kdeFrameworks }:
 
 stdenv.mkDerivation rec {
   name = "maia-icon-theme-${version}";
@@ -11,21 +11,19 @@ stdenv.mkDerivation rec {
     sha256 = "0f9l3k9abgg8islzddrxgbxaw6vbai5bvz5qi1v2fzir7ykx7bgj";
   };
 
-  dontBuild = true;
-  
-  installPhase = ''
-    install -dm 755 $out/share/icons
-    for f in "" "-dark"; do
-      rm icons$f/CMakeLists.txt
-      cp -dr --no-preserve='ownership' icons$f $out/share/icons/maia$f
-    done
-  '';
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    gtk3
+    kdeFrameworks.plasma-framework
+    kdeFrameworks.kwindowsystem
+  ];
 
   meta = with stdenv.lib; {
     description = "Icons based on Breeze and Super Flat Remix";
     homepage = https://github.com/manjaro/artwork-maia;
-    license = licenses.free;
-    maintainers = [ maintainers.mounium ];
+    license = licenses.free; # https://github.com/manjaro/artwork-maia/issues/27
+    maintainers = with maintainers; [ mounium ];
     platforms = platforms.all;
   };
 }
