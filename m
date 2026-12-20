From: "qtnihyaku" <362062771+ippyaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] helium-bin: enable strictDeps and __structuredAttrs
Date: Sun, 20 Dec 2026 13:54:39 +0000
Message-ID: <605069.patch.abfe0d016509@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069/commits/abfe0d016509de377ad2ad1b81751a30546e36bc
X-GitHub-Login: ippyaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135439.B3p0EKSdgqla7dhPcPRNrLWNACLQbVNdQMA0dS3RLTk@z>

---
 pkgs/by-name/he/helium-bin/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
index d45eb9f4c140..88bdaff85147 100644
--- a/pkgs/by-name/he/helium-bin/package.nix
+++ b/pkgs/by-name/he/helium-bin/package.nix
@@ -49,6 +49,8 @@ in
 stdenv.mkDerivation {
   inherit pname version;
   dontWrapQtApps = true;
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src =
     sources.${stdenv.hostPlatform.system}
@@ -85,18 +87,18 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
-      mkdir -p $out/bin $out/lib/helium-bin $out/share/applications $out/share/icons/hicolor/256x256/apps
+    mkdir -p $out/bin $out/lib/helium-bin $out/share/applications $out/share/icons/hicolor/256x256/apps
 
-      cp -r ./* $out/lib/helium-bin/
-      rm $out/lib/helium-bin/libqt5_shim.so
-      ln -s $out/lib/helium-bin/helium-wrapper $out/bin/helium
-      substituteInPlace $out/lib/helium-bin/helium-wrapper \
-    --replace-fail 'export CHROME_VERSION_EXTRA="custom"' 'export CHROME_VERSION_EXTRA="NixOS"'
+    cp -r ./* $out/lib/helium-bin/
+    rm -f $out/lib/helium-bin/libqt5_shim.so
+    ln -s $out/lib/helium-bin/helium-wrapper $out/bin/helium
+    substituteInPlace $out/lib/helium-bin/helium-wrapper \
+      --replace-fail 'export CHROME_VERSION_EXTRA="custom"' 'export CHROME_VERSION_EXTRA="NixOS"'
 
-
-      cp helium.desktop $out/share/applications/
-      cp product_logo_256.png $out/share/icons/hicolor/256x256/apps/helium.png
+    cp helium.desktop $out/share/applications/
+    cp product_logo_256.png $out/share/icons/hicolor/256x256/apps/helium.png
   '';
+
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"
