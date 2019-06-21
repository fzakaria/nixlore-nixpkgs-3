From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] pythonPackages.azure-applicationinsights: init at 0.1.0
Date: Fri, 21 Jun 2019 11:38:25 +0000
Message-ID: <63612.patch.69d1622ec3d7@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/69d1622ec3d7ed4e0cf645c5506e6f243e0770bc
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-applicationinsights/default.nix          | 14 ++++++--------
 pkgs/top-level/python-packages.nix                 |  4 ++--
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/azure-applicationinsights/default.nix b/pkgs/development/python-modules/azure-applicationinsights/default.nix
index 74f7cf61b13a..6ac433451700 100644
--- a/pkgs/development/python-modules/azure-applicationinsights/default.nix
+++ b/pkgs/development/python-modules/azure-applicationinsights/default.nix
@@ -1,18 +1,16 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
+{ lib, buildAzurePythonPackage, fetchPypi
 , azure-common
 , msrest
 }:
 
-buildPythonPackage rec {
-  pname = "azure-applicationinsights";
+buildAzurePythonPackage rec {
   version = "0.1.0";
+  pname = "azure-applicationinsights";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "6e1839169bb6ffd2d2c21ee3f4afbdd068ea428ad47cf884ea3167ecf7fd0859";
+    sha256 = "0n88zpvyqrrixa2ghz6li91fls6hpnpz9qqyqb9d5zxnkcb3j63f";
   };
 
   propagatedBuildInputs = [
@@ -25,8 +23,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "This is the Microsoft Azure Application Insights Client Library";
-    homepage = https://github.com/Azure/azure-sdk-for-python/tree/master/azure-applicotioninsights;
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/applicationinsights/azure-applicationinsights";
     license = licenses.mit;
-    maintainers = with maintainers; [ mwilsoninsight ];
+    maintainers = with maintainers; [ mwilsoninsight jonringer ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a464af680a48..fd1698663da0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -273,6 +273,8 @@ in {
 
   azure-nspkg = callPackage ../development/python-modules/azure-nspkg { };
 
+  azure-applicationinsights = callPackage ../development/python-modules/azure-applicationinsights { };
+
   azure-cli-core = callPackage ../development/python-modules/azure-cli-core { };
 
   azure-cli-telemetry = callPackage ../development/python-modules/azure-cli-telemetry { };
@@ -281,8 +283,6 @@ in {
 
   azure-cosmos = callPackage ../development/python-modules/azure-cosmos { };
 
-  azure-applicationinsights = callPackage ../development/python-modules/azure-applicationinsights { };
-
   azure-batch = callPackage ../development/python-modules/azure-batch { };
 
   azure-cosmosdb-nspkg = callPackage ../development/python-modules/azure-cosmosdb-nspkg { };
