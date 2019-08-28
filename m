From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-manager-qt: build using Qt mkDerivation
Date: Wed, 28 Aug 2019 09:16:58 +0000
Message-ID: <67613.patch.08d3c59d2084@nixpkgs.nixlore.dev>
In-Reply-To: <67613@nixpkgs.nixlore.dev>
References: <67613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67613/commits/08d3c59d20849be3818e74d5b05ca1d21e40f06e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/yubikey-manager-qt/default.nix | 38 +++++++++----------
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 18 insertions(+), 24 deletions(-)

diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
index 810c2f49a5ec..71e07f1d8223 100644
--- a/pkgs/tools/misc/yubikey-manager-qt/default.nix
+++ b/pkgs/tools/misc/yubikey-manager-qt/default.nix
@@ -1,24 +1,21 @@
-{ stdenv
-, fetchurl
-, wrapQtAppsHook
+{ fetchurl
+, lib
+, mkDerivation
 , pcsclite
 , pyotherside
-, pythonPackages
-, python3
+, python3Packages
 , qmake
 , qtbase
+, qtdeclarative
 , qtgraphicaleffects
 , qtquickcontrols
 , qtquickcontrols2
-, qtdeclarative
 , qtsvg
 , yubikey-manager
 , yubikey-personalization
 }:
 
-let inherit (stdenv) lib; in
-
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "yubikey-manager-qt";
   version = "1.1.3";
 
@@ -27,30 +24,29 @@ stdenv.mkDerivation rec {
     sha256 = "087ms9i0n3rm8a0hvc4a2dk3rffbm6rmgz0m8gbjk6g37iml6nb7";
   };
 
-  nativeBuildInputs = [ wrapQtAppsHook python3.pkgs.wrapPython qmake ];
-
   postPatch = ''
-    substituteInPlace ykman-gui/deployment.pri --replace '/usr/bin' "$out/bin"
+    substituteInPlace ykman-gui/deployment.pri \
+      --replace /usr/bin $out/bin
   '';
 
-  buildInputs = [ pythonPackages.python qtbase qtgraphicaleffects qtquickcontrols qtquickcontrols2 pyotherside ];
+  buildInputs = [ python3Packages.python qtbase qtgraphicaleffects qtquickcontrols qtquickcontrols2 pyotherside ];
+
+  nativeBuildInputs = [ python3Packages.wrapPython qmake ];
 
   enableParallelBuilding = true;
 
   pythonPath = [ yubikey-manager ];
 
-  dontWrapQtApps = true;
   postInstall = ''
     buildPythonPath "$pythonPath"
 
-    wrapQtApp $out/bin/ykman-gui \
-      --prefix LD_LIBRARY_PATH : "${stdenv.lib.getLib pcsclite}/lib:${yubikey-personalization}/lib" \
+    qtWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pcsclite yubikey-personalization]}"
       --prefix PYTHONPATH : "$program_PYTHONPATH"
+    )
 
-    mkdir -p $out/share/applications
-    cp resources/ykman-gui.desktop $out/share/applications/ykman-gui.desktop
-    mkdir -p $out/share/ykman-gui/icons
-    cp resources/icons/*.{icns,ico,png,xpm} $out/share/ykman-gui/icons
+    install -Dm444 -t $out/share/applications    resources/ykman-gui.desktop
+    install -Dm444 -t $out/share/ykman-gui/icons resources/icons/*.{icns,ico,png,xpm}
     substituteInPlace $out/share/applications/ykman-gui.desktop \
       --replace 'Exec=ykman-gui' "Exec=$out/bin/ykman-gui" \
   '';
@@ -60,7 +56,7 @@ stdenv.mkDerivation rec {
     description = "Cross-platform application for configuring any YubiKey over all USB interfaces.";
     homepage = https://developers.yubico.com/yubikey-manager-qt/;
     license = licenses.bsd2;
-    maintainers = [ maintainers.cbley ];
+    maintainers = with maintainers; [ cbley ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25a2e16cf468..66a1170947c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14150,9 +14150,7 @@ in
 
   yubikey-manager = callPackage ../tools/misc/yubikey-manager { };
 
-  yubikey-manager-qt = libsForQt5.callPackage ../tools/misc/yubikey-manager-qt {
-    pythonPackages = python3Packages;
-  };
+  yubikey-manager-qt = libsForQt5.callPackage ../tools/misc/yubikey-manager-qt { };
 
   yubikey-neo-manager = callPackage ../tools/misc/yubikey-neo-manager { };
 
