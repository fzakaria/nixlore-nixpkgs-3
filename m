From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.azure-mgmt-web: migrate to finalAttrs
Date: Sat, 19 Dec 2026 18:16:45 +0000
Message-ID: <604749.patch.c20fcc5c5fd3@nixpkgs.nixlore.dev>
In-Reply-To: <604749@nixpkgs.nixlore.dev>
References: <604749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604749/commits/c20fcc5c5fd3c06efbf5f89c1b89da20d3ffbe20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/azure-mgmt-web/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-web/default.nix b/pkgs/development/python-modules/azure-mgmt-web/default.nix
index e36950a780f7..4d3a28332183 100644
--- a/pkgs/development/python-modules/azure-mgmt-web/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-web/default.nix
@@ -10,14 +10,14 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-web";
   version = "11.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_web";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-3V53pNdPxHk1xCDDN+fpY4XJW8Hakrf1Zgh9+Nu+5bQ=";
   };
 
@@ -37,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "This is the Microsoft Azure Web Apps Management Client Library";
     homepage = "https://github.com/Azure/azure-sdk-for-python";
-    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-web_${version}/sdk/appservice/azure-mgmt-web/CHANGELOG.md";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-web_${finalAttrs.version}/sdk/appservice/azure-mgmt-web/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ maxwilson ];
   };
-}
+})
