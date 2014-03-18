From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] IntelliJ IDEA version bump (13.0.2->13.1)
Date: Tue, 18 Mar 2014 22:32:05 +0000
Message-ID: <1981.patch.d9ed832f7e2f@nixpkgs.nixlore.dev>
In-Reply-To: <1981@nixpkgs.nixlore.dev>
References: <1981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1981/commits/d9ed832f7e2f239ea2ae7e9ee9f6096c5a7d7c75
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 24 +++++++++++++---------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index 31812bcb9895..87225b86a515 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -4,6 +4,10 @@
 
 let
 
+  version = "13.1";
+
+  build = "135.475";
+
   buildIdea =
   { name, src, description, license }:
 
@@ -64,23 +68,23 @@ let
 
 in {
 
-  idea_community_1302 = buildIdea {
-    name = "idea-IC-133.696";
-    description = "IntelliJ IDEA 13 Community Edition";
+  idea_community_131 = buildIdea {
+    name = "idea-IC-${build}";
+    description = "IntelliJ IDEA ${version} Community Edition";
     license = stdenv.lib.licenses.asl20.shortName;
     src = fetchurl {
-      url = http://download-ln.jetbrains.com/idea/ideaIC-13.0.2.tar.gz;
-      sha256 = "a776878c2dba877761b74d2886d006f64eec3c9694dbd1578380287a9c8cbd53";
+      url = "http://download-ln.jetbrains.com/idea/ideaIC-${version}.tar.gz";
+      sha256 = "1w7ydxb9bsarbylf28541b58dn93qc884x0nkg8sl99h43mhyjlj";
     };
   };
 
-  idea_ultimate_1302 = buildIdea {
-    name = "idea-IU-133.696";
-    description = "IntelliJ IDEA 13 Ultimate Edition";
+  idea_ultimate_131 = buildIdea {
+    name = "idea-IU-${build}";
+    description = "IntelliJ IDEA ${version} Ultimate Edition";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
-      url = http://download-ln.jetbrains.com/idea/ideaIU-13.0.2.tar.gz;
-      sha256 = "7ba9499ecc82029470712d6ead520db1e2cf520e4f86d382cbdea1d0052712d0";
+      url = "http://download-ln.jetbrains.com/idea/ideaIU-${version}.tar.gz";
+      sha256 = "018mhrs0wg3zc71wbf6zvdvmvkg85g2r7cwl56j400q8iry2isiq";
     };
   };
 
