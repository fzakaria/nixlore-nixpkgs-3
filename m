From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] tutanota-desktop: keep desktop integration working across updates
Date: Thu, 24 Dec 2026 09:41:13 +0000
Message-ID: <606832.patch.7e84095d7fb2@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/7e84095d7fb285c5530b8b97e37bc49b63f2726b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094113.UbQnp3EG8OR7Lf6XmJscsnrcUTA4NqqcmSQRjWu6-Gg@z>

(cherry picked from commit 3584a093ae80e5e7fa4335bfcfad6d431b7ca429)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 66 ++++++++++++--------
 pkgs/by-name/tu/tutanota-desktop/update.sh   |  2 +-
 2 files changed, 42 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index 9a3007490682..b4094331702a 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -21,7 +21,13 @@ let
     hash = "sha256-szE89Pbndaqkl0zoFY+xqqYAYhbKij20N2p8L9Z/JDM=";
   };
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    sources = {
+      linux = linuxSrc;
+      darwin = darwinSrc;
+    };
+  };
 
   meta = {
     description = "Tuta official desktop client";
@@ -37,37 +43,47 @@ let
     platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
   };
 
-  linux = appimageTools.wrapType2 {
-    inherit
-      pname
-      version
-      passthru
-      meta
-      ;
-    src = linuxSrc;
-
-    extraPkgs = pkgs: [ pkgs.libsecret ];
-
-    nativeBuildInputs = [ makeWrapper ];
-
-    extraInstallCommands =
-      let
-        appimageContents = appimageTools.extract {
-          inherit pname version;
-          src = linuxSrc;
-        };
-      in
-      ''
+  linux =
+    let
+      appimageContents = appimageTools.extract {
+        inherit pname version;
+        src = linuxSrc;
+
+        # This disables Tuta's own autoupdater.
+        postExtract = ''
+          rm $out/resources/app-update.yml
+        '';
+      };
+    in
+    appimageTools.wrapAppImage {
+      inherit
+        pname
+        version
+        passthru
+        meta
+        ;
+      src = appimageContents;
+
+      extraPkgs = pkgs: [ pkgs.libsecret ];
+
+      nativeBuildInputs = [ makeWrapper ];
+
+      # Tuta's desktop integration writes $APPIMAGE (falling back to the
+      # versioned store path of the electron binary) into the Exec= line of the
+      # .desktop/autostart entries and into its "do not ask again" list. Point
+      # this at the stable command name so these survive package updates.
+      extraInstallCommands = ''
         install -Dm 444 ${appimageContents}/tutanota-desktop.desktop -t $out/share/applications
         cp -r ${appimageContents}/usr/share/icons/. $out/share/icons
 
         substituteInPlace $out/share/applications/tutanota-desktop.desktop \
-          --replace 'Exec=AppRun' 'Exec=${pname}'
+          --replace-fail 'Exec=AppRun' 'Exec=${pname}'
 
         wrapProgram $out/bin/tutanota-desktop \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+          --set APPIMAGE ${pname}
       '';
-  };
+    };
 
   darwin = stdenvNoCC.mkDerivation {
     inherit
diff --git a/pkgs/by-name/tu/tutanota-desktop/update.sh b/pkgs/by-name/tu/tutanota-desktop/update.sh
index b7ddd8c932e2..428d04d4335f 100755
--- a/pkgs/by-name/tu/tutanota-desktop/update.sh
+++ b/pkgs/by-name/tu/tutanota-desktop/update.sh
@@ -24,7 +24,7 @@ base="https://github.com/$repo/releases/download/$tagPrefix$version"
 
 linuxHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
   "$(nix-prefetch-url "$base/tutanota-desktop-linux.AppImage")")
-update-source-version tutanota-desktop "$version" "$linuxHash" --system=x86_64-linux --ignore-same-version
+update-source-version tutanota-desktop "$version" "$linuxHash" --system=x86_64-linux --source-key=passthru.sources.linux --ignore-same-version
 
 darwinHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
   "$(nix-prefetch-url "$base/tutanota-desktop-mac.dmg")")
