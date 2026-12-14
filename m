From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trimmomatic: 0.40 -> 0.42
Date: Mon, 14 Dec 2026 21:28:30 +0000
Message-ID: <602500.patch.3df4e709cce8@nixpkgs.nixlore.dev>
In-Reply-To: <602500@nixpkgs.nixlore.dev>
References: <602500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602500/commits/3df4e709cce830e92f6ad010720de6c15cafa922
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 769f6a04778fa48c8fd12d31d5f231367d63ef59)
---
 pkgs/by-name/tr/trimmomatic/package.nix | 26 ++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/tr/trimmomatic/package.nix b/pkgs/by-name/tr/trimmomatic/package.nix
index fb8194eb71e9..35b4e29afbf7 100644
--- a/pkgs/by-name/tr/trimmomatic/package.nix
+++ b/pkgs/by-name/tr/trimmomatic/package.nix
@@ -1,39 +1,43 @@
 {
   lib,
   fetchFromGitHub,
-  jre_minimal,
+  jdk25,
+  jre25_minimal,
   makeWrapper,
   stripJavaArchivesHook,
   maven,
+  git,
   nix-update-script,
 }:
 
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "trimmomatic";
-  version = "0.40";
+  version = "0.42";
 
   src = fetchFromGitHub {
     owner = "usadellab";
     repo = "Trimmomatic";
-    rev = "v${version}";
-    hash = "sha256-pLUjSVePN++G2XZrdKEdobgBO+UD0PZ9wlhSUlZ7na8=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-rzJbW+v1aqhUbRCqtS1f3lvzKaL2pRdjuBNovrCRcJ8=";
   };
 
-  mvnHash = "sha256-XSY60Z6/i9tc9C4dPRa6/Ldo8xU8smH9bmkBJcapy/I=";
+  mvnHash = "sha256-GRH0bBxZd3ks3ccfUV+TcNZo3tkPeKFTY15I4dqBqow=";
+  mvnJdk = jdk25;
 
   nativeBuildInputs = [
     makeWrapper
     stripJavaArchivesHook
+    git
   ];
 
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 target/trimmomatic-${version}.jar -t $out/share/trimmomatic
+    install -Dm644 target/trimmomatic-${finalAttrs.version}.jar -t $out/share/trimmomatic
     cp -r adapters $out/share/trimmomatic
 
-    makeWrapper ${lib.getBin jre_minimal}/bin/java $out/bin/trimmomatic \
-        --add-flags "-jar $out/share/trimmomatic/trimmomatic-${version}.jar"
+    makeWrapper ${lib.getBin jre25_minimal}/bin/java $out/bin/trimmomatic \
+        --add-flags "-jar $out/share/trimmomatic/trimmomatic-${finalAttrs.version}.jar"
 
     runHook postInstall
   '';
@@ -43,7 +47,7 @@ maven.buildMavenPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/usadellab/Trimmomatic/releases/tag/v${version}";
+    changelog = "https://github.com/usadellab/Trimmomatic/releases/tag/v${finalAttrs.version}";
     description = "Flexible read trimming tool for Illumina NGS data";
     longDescription = ''
       Trimmomatic performs a variety of useful trimming tasks for illumina
@@ -61,4 +65,4 @@ maven.buildMavenPackage rec {
     mainProgram = "trimmomatic";
     maintainers = [ lib.maintainers.kupac ];
   };
-}
+})
