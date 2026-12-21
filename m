From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] yelp-tools: enable strictDeps
Date: Mon, 21 Dec 2026 12:08:32 +0000
Message-ID: <605482.patch.c9f0f9d2bcfd@nixpkgs.nixlore.dev>
In-Reply-To: <605482@nixpkgs.nixlore.dev>
References: <605482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605482/commits/c9f0f9d2bcfdc339bf3a25eb55f679c583be1754
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ye/yelp-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ye/yelp-tools/package.nix b/pkgs/by-name/ye/yelp-tools/package.nix
index 887f5a0d05cc..7e45633eb457 100644
--- a/pkgs/by-name/ye/yelp-tools/package.nix
+++ b/pkgs/by-name/ye/yelp-tools/package.nix
@@ -27,6 +27,9 @@ python3.pkgs.buildPythonApplication rec {
     pkg-config
     meson
     ninja
+    itstool # build script checks for its presence but I am not sure if anything uses it
+    libxml2 # Meson checks for xmllint
+    libxslt # Meson checks for xsltproc
   ];
 
   propagatedBuildInputs = [
@@ -35,7 +38,6 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   buildInputs = [
-    itstool # build script checks for its presence but I am not sure if anything uses it
     yelp-xsl
   ];
 
@@ -43,8 +45,6 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.lxml
   ];
 
-  strictDeps = false; # TODO: Meson cannot find xmllint otherwise. Maybe add it to machine file?
-
   doCheck = true;
 
   passthru = {
