From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] unciv: modernize
Date: Mon, 21 Dec 2026 07:47:45 +0000
Message-ID: <605373.patch.0cea899328c7@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/0cea899328c7df8ddc67d550e40a5ebd1e0f6bbb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/un/unciv/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 75eed6ee5670..2b9fd9a6c01c 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -36,12 +36,15 @@ let
     ]
   );
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "unciv";
   inherit version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
+    url = "https://github.com/yairm210/Unciv/releases/download/${finalAttrs.version}/Unciv.jar";
     hash = "sha256-ISfd6AU+EgXwSA/Fc7sCxLUUYVq0XELCAyv0ywUu83o=";
   };
 
@@ -58,7 +61,7 @@ stdenv.mkDerivation rec {
     makeWrapper ${jre}/bin/java $out/bin/unciv \
       --prefix LD_LIBRARY_PATH : "${envLibPath}" \
       --prefix PATH : ${lib.makeBinPath [ jre ]} \
-      --add-flags "-jar ${src}"
+      --add-flags "-jar ${finalAttrs.src}"
 
     install -Dm444 ${desktopIcon} $out/share/icons/hicolor/512x512/apps/unciv.png
 
@@ -78,4 +81,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mpl20;
     platforms = lib.platforms.all;
   };
-}
+})
