From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] vscode: use fetchOneOf
Date: Sat, 15 Oct 2016 16:05:30 +0000
Message-ID: <19582.patch.04a935acd514@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582/commits/04a935acd5145e2e31ca8787b43e3c9af3c61462
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/default.nix | 35 +++++++++-----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
index f7983f713850..f4895bd97cdd 100644
--- a/pkgs/applications/editors/vscode/default.nix
+++ b/pkgs/applications/editors/vscode/default.nix
@@ -1,32 +1,29 @@
-{ stdenv, lib, callPackage, fetchurl, unzip, atomEnv, makeDesktopItem,
-  makeWrapper, libXScrnSaver }:
+{ stdenv, lib, fetchOneOf, unzip, atomEnv, makeDesktopItem, makeWrapper
+, libXScrnSaver
+}:
 
 let
   version = "1.6.1";
   rev = "9e4e44c19e393803e2b05fe2323cf4ed7e36880e";
-
-  sha256 = if stdenv.system == "i686-linux"    then "1aks84siflpjbd2s9y1f0vvvf3nas4f50cimjf25lijxzjxrlivy"
-      else if stdenv.system == "x86_64-linux"  then "05kbi081ih64fadj4k74grkk9ca3wga6ybwgs5ld0bal4ilw1q6i"
-      else if stdenv.system == "x86_64-darwin" then "00p2m8b0l3pkf5k74szw6kcql3j1fjnv3rwnhy24wfkg4b4ah2x9"
-      else throw "Unsupported system: ${stdenv.system}";
-
   urlBase = "https://az764295.vo.msecnd.net/stable/${rev}/";
-
-  urlStr = if stdenv.system == "i686-linux" then
-        urlBase + "code-stable-code_${version}-1476372351_i386.tar.gz"
-      else if stdenv.system == "x86_64-linux" then
-        urlBase + "code-stable-code_${version}-1476373175_amd64.tar.gz"
-      else if stdenv.system == "x86_64-darwin" then
-        urlBase + "VSCode-darwin-stable.zip"
-      else throw "Unsupported system: ${stdenv.system}";
 in
   stdenv.mkDerivation rec {
     name = "vscode-${version}";
     inherit version;
 
-    src = fetchurl {
-      url = urlStr;
-      inherit sha256;
+    src = fetchOneOf stdenv.system {
+      "i686-linux" = {
+        url = "${urlBase}/code-stable-code_${version}-1476372351_i386.tar.gz";
+        sha256 = "1aks84siflpjbd2s9y1f0vvvf3nas4f50cimjf25lijxzjxrlivy";
+      };
+      "x86_64-linux" = {
+        url = "${urlBase}/code-stable-code_${version}-1476373175_amd64.tar.gz";
+        sha256 = "05kbi081ih64fadj4k74grkk9ca3wga6ybwgs5ld0bal4ilw1q6i";
+      };
+      "x86_64-darwin" = {
+        url = "${urlBase}/VSCode-darwin-stable.zip";
+        sha256 = "00p2m8b0l3pkf5k74szw6kcql3j1fjnv3rwnhy24wfkg4b4ah2x9";
+      };
     };
 
     desktopItem = makeDesktopItem {
