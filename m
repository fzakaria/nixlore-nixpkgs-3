From: "charps" <charps@charps.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: use finalAttrs
Date: Tue, 15 Dec 2026 08:48:16 +0000
Message-ID: <602693.patch.3c7b018de8db@nixpkgs.nixlore.dev>
In-Reply-To: <602693@nixpkgs.nixlore.dev>
References: <602693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602693/commits/3c7b018de8db66fd9d585ead3d8fd22b45172d2e
X-GitHub-Login: Bailey-Moir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 45 +++++++++++++++-------------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index f48d06fdad22..c143e21f576d 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -37,26 +37,23 @@ let
     ];
   };
 
-  srcs = {
+  versionSrcs = version': {
     x86_64-linux = fetchurl {
-      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}.tar.gz";
+      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version'}/obsidian-${version'}.tar.gz";
       hash = "sha256-CQdPBjXs82YwfYCND+wGwBqHoLzGbabTQSbO7ODrhRk=";
     };
 
     aarch64-linux = fetchurl {
-      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}-arm64.tar.gz";
+      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version'}/obsidian-${version'}-arm64.tar.gz";
       hash = "sha256-rMIZ5X4mMMSTbnZVEmVytiFn6gLC5m+MJclIrQcrTnA=";
     };
 
     aarch64-darwin = fetchurl {
-      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.dmg";
+      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version'}/Obsidian-${version'}.dmg";
       hash = "sha256-4Fx+PiJisUyWW7JG3LdKMPyQmL1mnkKVfE2feI0E/fQ=";
     };
   };
 
-  src =
-    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
   icon = fetchurl {
     url = "https://obsidian.md/images/obsidian-logo-gradient.svg";
     hash = "sha256-EZsBuWyZ9zYJh0LDKfRAMTtnY70q6iLK/ggXlplDEoA=";
@@ -73,15 +70,19 @@ let
     mimeTypes = [ "x-scheme-handler/obsidian" ];
   };
 
-  linux = stdenv.mkDerivation {
+  linux = stdenv.mkDerivation (finalAttrs: {
     inherit
       pname
       version
-      src
       desktopItem
       icon
       meta
       ;
+
+    src =
+      finalAttrs.passthru.srcs.${stdenv.hostPlatform.system}
+        or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
     nativeBuildInputs = [
       autoPatchelfHook
       makeWrapper
@@ -107,37 +108,41 @@ let
       install -m 755 -D obsidian-cli $out/bin/obsidian-cli
       install -m 444 -D resources/app.asar $out/share/obsidian/app.asar
       install -m 444 -D resources/obsidian.asar $out/share/obsidian/obsidian.asar
-      install -m 444 -D "${desktopItem}/share/applications/"* \
+      install -m 444 -D "${finalAttrs.desktopItem}/share/applications/"* \
         -t $out/share/applications/
       for size in 16 24 32 48 64 128 256 512; do
         mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-        magick -background none ${icon} -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/obsidian.png
+        magick -background none ${finalAttrs.icon} -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/obsidian.png
       done
       runHook postInstall
     '';
 
     passthru = {
-      inherit srcs;
+      srcs = versionSrcs finalAttrs.version;
       updateScript = writeScript "updater" ''
         #!/usr/bin/env nix-shell
         #!nix-shell -i bash -p curl jq common-updater-scripts
         set -eu -o pipefail
         latestVersion="$(curl -sS https://raw.githubusercontent.com/obsidianmd/obsidian-releases/master/desktop-releases.json | jq -r '.latestVersion')"
-        for platform in ${toString meta.platforms}; do
+        for platform in ${toString finalAttrs.meta.platforms}; do
           update-source-version obsidian "$latestVersion" --ignore-same-version --source-key=passthru.srcs.$platform
         done
       '';
     };
-  };
+  });
 
-  darwin = stdenv.mkDerivation {
+  darwin = stdenv.mkDerivation (finalAttrs: {
     inherit
       pname
       version
-      src
       appname
       meta
       ;
+
+    src =
+      (versionSrcs finalAttrs.version).${stdenv.hostPlatform.system}
+        or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
     nativeBuildInputs = [
       makeWrapper
       _7zz
@@ -145,11 +150,11 @@ let
     installPhase = ''
       runHook preInstall
       mkdir -p $out/{Applications,bin}
-      cp -R ${appname}.app $out/Applications
-      makeWrapper $out/Applications/${appname}.app/Contents/MacOS/${appname} $out/bin/obsidian
-      makeWrapper $out/Applications/${appname}.app/Contents/MacOS/obsidian-cli $out/bin/obsidian-cli
+      cp -R ${finalAttrs.appname}.app $out/Applications
+      makeWrapper $out/Applications/${finalAttrs.appname}.app/Contents/MacOS/${finalAttrs.appname} $out/bin/obsidian
+      makeWrapper $out/Applications/${finalAttrs.appname}.app/Contents/MacOS/obsidian-cli $out/bin/obsidian-cli
       runHook postInstall
     '';
-  };
+  });
 in
 if stdenv.hostPlatform.isDarwin then darwin else linux
