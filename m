From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] sqlite-jdbc: modernize
Date: Mon, 21 Dec 2026 07:47:47 +0000
Message-ID: <605373.patch.19e14fc18e9a@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/19e14fc18e9afc25c4aa67323177384a1b582267
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sq/sqlite-jdbc/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sq/sqlite-jdbc/package.nix b/pkgs/by-name/sq/sqlite-jdbc/package.nix
index 4a1ff93e7808..12e54db2f170 100644
--- a/pkgs/by-name/sq/sqlite-jdbc/package.nix
+++ b/pkgs/by-name/sq/sqlite-jdbc/package.nix
@@ -4,27 +4,35 @@
   fetchMavenArtifact,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sqlite-jdbc";
   version = "3.49.1.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchMavenArtifact {
     groupId = "org.xerial";
     artifactId = "sqlite-jdbc";
-    inherit version;
+    version = finalAttrs.version;
     hash = "sha256-XIYJ0so0HeuMb3F3iXS1ukmVx9MtfHyJ2TkqPnLDkpE=";
   };
 
   installPhase = ''
-    install -m444 -D ${src}/share/java/*${pname}-${version}.jar "$out/share/java/${pname}-${version}.jar"
+    runHook preInstall
+
+    install -m444 -D ${finalAttrs.src}/share/java/*${finalAttrs.pname}-${finalAttrs.version}.jar "$out/share/java/${finalAttrs.pname}-${finalAttrs.version}.jar"
+
+    runHook postInstall
   '';
 
   meta = {
     homepage = "https://github.com/xerial/sqlite-jdbc";
     description = "Library for accessing and creating SQLite database files in Java";
+    changelog = "https://github.com/xerial/sqlite-jdbc/releases";
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ jraygauthier ];
   };
-}
+})
