From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlyre: 0.14.1 -> 0.15.0
Date: Tue, 15 Dec 2026 21:31:16 +0000
Message-ID: <602963.patch.ccfcd48ee4a1@nixpkgs.nixlore.dev>
In-Reply-To: <602963@nixpkgs.nixlore.dev>
References: <602963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602963/commits/ccfcd48ee4a19413616a3c9b437c71d7455aa8d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/TeXlyre/texlyre/releases/tag/v0.15.0
Diff: https://github.com/TeXlyre/texlyre/compare/v0.14.1...v0.15.0

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 0fb9705f86cba9e183720d91df73813c387807c7)
---
 pkgs/by-name/te/texlyre/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
index 020ec13cd736..6238fe7ce593 100644
--- a/pkgs/by-name/te/texlyre/package.nix
+++ b/pkgs/by-name/te/texlyre/package.nix
@@ -13,16 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "texlyre";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "TeXlyre";
     repo = "texlyre";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JS4j+TXexPO1Ye/Sz0fxWGjaBjIqrA60F3a4VRUL2kE=";
+    hash = "sha256-mhJijOsW/EEa70p7pEPIphQ+ZOeHtCUCOS+JR2yFxyo=";
   };
 
-  npmDepsHash = "sha256-MNJo0A6y1PaifgpiFLyeVS2B6mBuDO9tjZFlZXGU9sQ=";
+  npmDepsHash = "sha256-UMBXQHkMfGUnZA3R1KizLmDq8BGis9wQdcycDvVpTzk=";
 
   postPatch = ''
     sed -i 's/"version": ".*"/"version": "${finalAttrs.version}"/' package.json
@@ -71,12 +71,12 @@ buildNpmPackage (finalAttrs: {
     updateScript = ./update.sh;
     drawioEmbed = stdenvNoCC.mkDerivation (finalAttrs: {
       pname = "drawio-embed";
-      version = "31.6.1";
+      version = "32.7.10";
       src = fetchFromGitHub {
         owner = "TeXlyre";
         repo = "drawio-embed-mirror";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-lcttcu7N61ZoKGQgUPn7l7yRF8MXmO0tD9uzJ1V9Z94=";
+        hash = "sha256-2m9VL3viNwQD2WdR4AZMgm4colr7BBah6jc3pzR7zK0=";
       };
       dontBuild = true;
       installPhase = "cp -a . $out";
