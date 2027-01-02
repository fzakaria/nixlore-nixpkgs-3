From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mqttx: 1.12.1 -> 1.14.1
Date: Sat, 02 Jan 2027 08:23:49 +0000
Message-ID: <610485.patch.ff5eda16c487@nixpkgs.nixlore.dev>
In-Reply-To: <610485@nixpkgs.nixlore.dev>
References: <610485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610485/commits/ff5eda16c4873a0ab756d09958cdb9d397dafb2b
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/emqx/MQTTX/releases/tag/v1.14.1

This release includes the upstream fix for CVE-2026-126495.
See: https://github.com/emqx/MQTTX/pull/2183

The new AppImage also ships a 512x512 icon, so the derivation now uses
the icon directly, removing the ImageMagick dependency.

Refs: #587347

Assisted-By: pi (gpt-6.2-sol)
---
 pkgs/by-name/mq/mqttx/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mq/mqttx/package.nix b/pkgs/by-name/mq/mqttx/package.nix
index 0b8a3bb503c0..35be6c0585c5 100644
--- a/pkgs/by-name/mq/mqttx/package.nix
+++ b/pkgs/by-name/mq/mqttx/package.nix
@@ -3,12 +3,11 @@
   stdenv,
   fetchurl,
   appimageTools,
-  imagemagick,
 }:
 
 let
   pname = "mqttx";
-  version = "1.12.1";
+  version = "1.14.1";
 
   suffixedUrl =
     suffix:
@@ -16,11 +15,11 @@ let
   sources = {
     "aarch64-linux" = fetchurl {
       url = suffixedUrl "-arm64";
-      hash = "sha256-IfxPrr4VjSGFOWjrpiwwq9OKQ33J1YIJKK0ILF9nTXw=";
+      hash = "sha256-7TtrW7zqhxoY7m3T2OB4TRxc6cYN90nRONWFgEVQZqA=";
     };
     "x86_64-linux" = fetchurl {
       url = suffixedUrl "";
-      hash = "sha256-TUtW2heIjTB+mb8U8v90Saz98alha3aFjqHotWW4tgw=";
+      hash = "sha256-hvlcbVscjHNQn8Qjf/A7DKH5P69OaCBHB8jxaI8F8fc=";
     };
   };
 
@@ -39,10 +38,7 @@ appimageTools.wrapType2 {
 
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/1024x1024/apps/${pname}.png
-
-    ${imagemagick}/bin/convert ${appimageContents}/mqttx.png -resize 512x512 ${pname}_512.png
-    install -m 444 -D ${pname}_512.png $out/share/icons/hicolor/512x512/apps/${pname}.png
+    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/512x512/apps/${pname}.png
 
     substituteInPlace $out/share/applications/${pname}.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=${pname}'
