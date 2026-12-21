From: "Gabriel Santos" <git@gs-101.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zotero-translation-server: 2.0.5-unstable-2023-07-13 -> 2.0.5-unstable-2026-12-07
Date: Mon, 21 Dec 2026 20:31:26 +0000
Message-ID: <605698.patch.ad21e138f3e2@nixpkgs.nixlore.dev>
In-Reply-To: <605698@nixpkgs.nixlore.dev>
References: <605698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605698/commits/ad21e138f3e21da008c52a2d32261e85ae2b3015
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/by-name/zo/zotero-translation-server/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zo/zotero-translation-server/package.nix b/pkgs/by-name/zo/zotero-translation-server/package.nix
index b85c5ab9be9d..51e45882359f 100644
--- a/pkgs/by-name/zo/zotero-translation-server/package.nix
+++ b/pkgs/by-name/zo/zotero-translation-server/package.nix
@@ -7,17 +7,17 @@
 
 buildNpmPackage {
   pname = "zotero-translation-server";
-  version = "2.0.5-unstable-2023-07-13";
+  version = "2.0.5-unstable-2026-12-07";
 
   src = fetchFromGitHub {
     owner = "zotero";
     repo = "translation-server";
-    rev = "cf96d57f4e2af66fee7df9bad00681b3f4ac7d77";
-    hash = "sha256-GJn7UAl0raVGzplvFzo4A0RUjNbyGt/YI2mt1UZIJv0=";
+    rev = "dc641b4e03bd0ac9060ece42e4b823301475afbd";
+    hash = "sha256-Yap+ds5QTJtVXmQEJP3AN+dlaV1lVYB8nZPi+M94k9c=";
     fetchSubmodules = true;
   };
 
-  npmDepsHash = "sha256-JHoBxUybs1GGRxEVG5GgX2mOCplTgR5dcPjnR42SEbY=";
+  npmDepsHash = "sha256-a9jrComPgnl/bB54BQls7LExBLE0v+0Ap+6genEVVxk=";
 
   makeCacheWritable = true;
 
@@ -25,7 +25,7 @@ buildNpmPackage {
 
   postInstall = ''
     mkdir -p $out/bin/ $out/share/zotero-translation-server/
-    makeWrapper ${nodejs}/bin/node $out/bin/translation-server \
+    makeWrapper ${lib.getExe nodejs} $out/bin/translation-server \
       --add-flags "$out/lib/node_modules/translation-server/src/server.js"
     ln -s $out/lib/node_modules/translation-server/config $out/share/zotero-translation-server/config
     ln -s $out/lib/node_modules/translation-server/modules $out/share/zotero-translation-server/modules
