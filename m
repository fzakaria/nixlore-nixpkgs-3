From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wootility: add darwin support
Date: Thu, 26 Nov 2026 23:43:56 +0000
Message-ID: <593907.patch.99bcb52fc193@nixpkgs.nixlore.dev>
In-Reply-To: <593907@nixpkgs.nixlore.dev>
References: <593907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593907/commits/99bcb52fc193c5ef1fed8a5f9951d5dad367b5cf
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* split sources to their appropriate platform, currently support
  `x86_64-linux`, and `aarch64-darwin`. Have not tried building for
  32-bit linux or other platforms, but seems upstream only provides
  support for aforementioned
* use `wooting.io/_backend/public/*` urls
* inspiration from `hamrs-pro`
* remove `aarch64-linux` platform and update metadata [1,2]

Related to:
 [1] https://github.com/NixOS/nixpkgs/pull/593907#discussion_r4805976234
 [2] https://github.com/NixOS/nixpkgs/pull/593907#discussion_r4805986196
---
 pkgs/by-name/wo/wootility/package.nix | 110 +++++++++++++++++++-------
 1 file changed, 83 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index 8d33c44bf3e0..3d574d6702c3 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -1,45 +1,40 @@
 {
+  stdenvNoCC,
   appimageTools,
   fetchurl,
   lib,
   makeWrapper,
+  _7zz,
 }:
-
-appimageTools.wrapType2 (finalAttrs: {
+let
   pname = "wootility";
   version = "5.4.2";
-  src = fetchurl {
-    url = "https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/Wootility-${finalAttrs.version}.AppImage";
-    hash = "sha512-3n73cnXW81w+7ta6+nnPymEriU9CpfKwX8DFNuxuNMMEBCyL6YgpQmxa0qKY6hr9WiiHQyuqvrSe+bXURwv31w==";
-  };
-
-  passthru.updateScript = ./update.sh;
 
-  nativeBuildInputs = [ makeWrapper ];
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://wooting.io/_backend/public/wootility/download?os=linux&version=${version}";
+      hash = "sha512-3n73cnXW81w+7ta6+nnPymEriU9CpfKwX8DFNuxuNMMEBCyL6YgpQmxa0qKY6hr9WiiHQyuqvrSe+bXURwv31w==";
+    };
 
-  extraInstallCommands = ''
-    wrapProgram $out/bin/wootility \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
-    install -Dm444 ${finalAttrs.contents}/wootility.desktop -t $out/share/applications
-    install -Dm444 ${finalAttrs.contents}/wootility.png -t $out/share/icons
-    substituteInPlace $out/share/applications/wootility.desktop \
-      --replace-fail 'Exec=AppRun --no-sandbox' 'Exec=wootility'
-  '';
+    aarch64-darwin = fetchurl {
+      url = "https://wooting.io/_backend/public/wootility/download?os=mac&platform=arm64&version=${version}";
+      hash = "sha256-TU6QtBaZkJAPf7nWrtFurRB6rrpyvtFqaKN9PB94kS4=";
+    };
+  };
 
-  profile = ''
-    export LC_ALL=C.UTF-8
-  '';
+  throwSys = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
+  src = srcs.${stdenvNoCC.hostPlatform.system} or throwSys;
 
-  extraPkgs =
-    pkgs: with pkgs; [
-      libxkbfile
-    ];
+  passthru.updateScript = ./update.sh;
 
   meta = {
     homepage = "https://wooting.io/wootility";
     description = "Customization and management software for Wooting keyboards";
-    platforms = lib.platforms.linux;
+    changelog = "https://wooting.io/wootility/changelogs/${version}";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       sodiboo
@@ -48,4 +43,65 @@ appimageTools.wrapType2 (finalAttrs: {
     ];
     mainProgram = "wootility";
   };
-})
+
+  linux = appimageTools.wrapType2 (finalAttrs: {
+    inherit
+      pname
+      version
+      src
+      passthru
+      meta
+      ;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    extraInstallCommands = ''
+      wrapProgram $out/bin/wootility \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+
+      install -Dm444 ${finalAttrs.contents}/wootility.desktop -t $out/share/applications
+      install -Dm444 ${finalAttrs.contents}/wootility.png -t $out/share/icons
+      substituteInPlace $out/share/applications/wootility.desktop \
+        --replace-fail 'Exec=AppRun --no-sandbox' 'Exec=wootility'
+    '';
+
+    profile = ''
+      export LC_ALL=C.UTF-8
+    '';
+
+    extraPkgs =
+      pkgs: with pkgs; [
+        libxkbfile
+      ];
+
+  });
+
+  darwin = stdenvNoCC.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      passthru
+      meta
+      ;
+
+    nativeBuildInputs = [
+      _7zz
+      makeWrapper
+    ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications
+      cp -r Wootility*/*.app $out/Applications
+
+      makeWrapper "$out/Applications/Wootility.app/Contents/MacOS/Wootility" $out/bin/wootility
+
+      runHook postInstall
+    '';
+  };
+in
+if stdenvNoCC.hostPlatform.isDarwin then darwin else linux
