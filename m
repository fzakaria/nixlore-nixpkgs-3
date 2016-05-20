From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] numix-gtk-theme: moved from "pkgs/misc/themes/gtk3/" to "pkgs/misc/themes/"
Date: Fri, 20 May 2016 15:04:33 +0000
Message-ID: <15582.patch.2d4b6129f996@nixpkgs.nixlore.dev>
In-Reply-To: <15582@nixpkgs.nixlore.dev>
References: <15582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15582/commits/2d4b6129f9960d00c05a3f9657efe24949647216
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/gtk3/numix-gtk-theme/default.nix   | 25 -------------------
 pkgs/misc/themes/numix-gtk-theme/default.nix  | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 26 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/misc/themes/gtk3/numix-gtk-theme/default.nix
 create mode 100644 pkgs/misc/themes/numix-gtk-theme/default.nix

diff --git a/pkgs/misc/themes/gtk3/numix-gtk-theme/default.nix b/pkgs/misc/themes/gtk3/numix-gtk-theme/default.nix
deleted file mode 100644
index 555e1ef508c8..000000000000
--- a/pkgs/misc/themes/gtk3/numix-gtk-theme/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  version = "2.5.1";
-  name = "numix-gtk-theme-${version}";
-  
-  src = fetchurl {
-    url = "https://github.com/numixproject/Numix/archive/v${version}.tar.gz";
-    sha256 = "0y6c4xr2n9sygxhgviwd97l02n17n53bkpfp62srkm05cq0jy87k";
-  };
-
-  dontBuild = true;
-
-  installPhase = ''
-    install -dm 755 $out/share/themes/Numix
-    cp -dr --no-preserve='ownership' {LICENSE,CREDITS,index.theme,gtk-2.0,gtk-3.0,metacity-1,openbox-3,unity,xfce-notify-4.0,xfwm4} $out/share/themes/Numix/
-  '';
-  
-  meta = {
-    description = "Numix GTK theme";
-    homepage = https://numixproject.org;
-    license = stdenv.lib.licenses.gpl3;
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/misc/themes/numix-gtk-theme/default.nix b/pkgs/misc/themes/numix-gtk-theme/default.nix
new file mode 100644
index 000000000000..555e1ef508c8
--- /dev/null
+++ b/pkgs/misc/themes/numix-gtk-theme/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "2.5.1";
+  name = "numix-gtk-theme-${version}";
+  
+  src = fetchurl {
+    url = "https://github.com/numixproject/Numix/archive/v${version}.tar.gz";
+    sha256 = "0y6c4xr2n9sygxhgviwd97l02n17n53bkpfp62srkm05cq0jy87k";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -dm 755 $out/share/themes/Numix
+    cp -dr --no-preserve='ownership' {LICENSE,CREDITS,index.theme,gtk-2.0,gtk-3.0,metacity-1,openbox-3,unity,xfce-notify-4.0,xfwm4} $out/share/themes/Numix/
+  '';
+  
+  meta = {
+    description = "Numix GTK theme";
+    homepage = https://numixproject.org;
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ca243a52205..87b04d6e678b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15708,7 +15708,7 @@ in
 
   mate-themes = callPackage ../misc/themes/mate-themes { };
 
-  numix-gtk-theme = callPackage ../misc/themes/gtk3/numix-gtk-theme { };
+  numix-gtk-theme = callPackage ../misc/themes/numix-gtk-theme { };
 
   kde5PackagesFun = self: with self; {
 
