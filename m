From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] skimpdf: modernize
Date: Mon, 21 Dec 2026 07:47:43 +0000
Message-ID: <605373.patch.4058a5d99168@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/4058a5d991686c8e2b7752ce856adf538fd9069c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sk/skimpdf/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sk/skimpdf/package.nix b/pkgs/by-name/sk/skimpdf/package.nix
index d29d157a59c2..3c89f4c6be3e 100644
--- a/pkgs/by-name/sk/skimpdf/package.nix
+++ b/pkgs/by-name/sk/skimpdf/package.nix
@@ -5,13 +5,16 @@
   fetchurl,
   makeWrapper,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "Skim";
   version = "1.7.9";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    name = "Skim-${version}.dmg";
-    url = "mirror://sourceforge/project/skim-app/Skim/Skim-${version}/Skim-${version}.dmg";
+    name = "Skim-${finalAttrs.version}.dmg";
+    url = "mirror://sourceforge/project/skim-app/Skim/Skim-${finalAttrs.version}/Skim-${finalAttrs.version}.dmg";
     hash = "sha256-0IfdLeH6RPxf4OZWnNltN7tvvZWbWDQaMCmazd4UUi4=";
   };
 
@@ -35,10 +38,11 @@ stdenv.mkDerivation rec {
   meta = {
     description = "PDF reader and note-taker for macOS";
     homepage = "https://skim-app.sourceforge.io/";
+    changelog = "https://sourceforge.net/p/skim-app/news/";
     license = lib.licenses.bsd0;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "Skim.app";
     maintainers = with lib.maintainers; [ YvesStraten ];
     platforms = lib.platforms.darwin;
   };
-}
+})
