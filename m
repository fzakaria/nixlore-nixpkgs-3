From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] elementary-icon-theme: use CMake, build GTK icon cache
Date: Sat, 24 Feb 2018 11:52:20 +0000
Message-ID: <35466.patch.5a22c587eb88@nixpkgs.nixlore.dev>
In-Reply-To: <35466@nixpkgs.nixlore.dev>
References: <35466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35466/commits/5a22c587eb884387ea0a7b8ef7a5f68d01ab8c80
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icons/elementary-icon-theme/default.nix   | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/data/icons/elementary-icon-theme/default.nix b/pkgs/data/icons/elementary-icon-theme/default.nix
index 77d29d52507e..db4b5ea6387b 100644
--- a/pkgs/data/icons/elementary-icon-theme/default.nix
+++ b/pkgs/data/icons/elementary-icon-theme/default.nix
@@ -1,26 +1,19 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, cmake, gtk3 }:
 
 stdenv.mkDerivation rec {
+  name = "elementary-icon-theme-${version}";
   version = "4.3.1";
 
-  package-name = "elementary-icon-theme";
-
-  name = "${package-name}-${version}";
-
   src = fetchurl {
     url = "https://launchpad.net/elementaryicons/4.x/${version}/+download/${name}.tar.xz";
     sha256 = "1rp22igvnx71l94j5a6px142329djhk2psm1wfgbhdxbj23hw9kb";
   };
 
-  dontBuild = true;
+  nativeBuildInputs = [ cmake gtk3 ];
+
+  postPatch = "cat > volumeicon/CMakeLists.txt";
+  postFixup = "gtk-update-icon-cache $out/share/icons/elementary";
 
-  installPhase = ''
-    install -dm 755 $out/share/{icons,doc/$name}
-    cp -dr --no-preserve='ownership' . $out/share/icons/Elementary/
-    mv $out/share/icons/Elementary/{AUTHORS,CONTRIBUTORS,README.md} \
-      $out/share/doc/$name/
-    rm $out/share/icons/Elementary/{COPYING,pre-commit}
-  '';
 
   meta = with stdenv.lib; {
     description = "Elementary icon theme";
