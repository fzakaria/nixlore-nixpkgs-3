From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] pythonPackages.azure-cosmosdb-nspkg: init at 2.0.2
Date: Fri, 21 Jun 2019 11:38:28 +0000
Message-ID: <63612.patch.4a241a4ad9d5@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/4a241a4ad9d56f978127be4b478931d56b5aca83
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-cosmosdb-nspkg/default.nix          | 19 +++++++------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/azure-cosmosdb-nspkg/default.nix b/pkgs/development/python-modules/azure-cosmosdb-nspkg/default.nix
index fef2614e1aed..e90109499a95 100644
--- a/pkgs/development/python-modules/azure-cosmosdb-nspkg/default.nix
+++ b/pkgs/development/python-modules/azure-cosmosdb-nspkg/default.nix
@@ -1,29 +1,24 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
+{ lib, buildAzureCosmosdbPythonPackage, fetchPypi
 , azure-nspkg
 }:
 
-buildPythonPackage rec {
-  pname = "azure-cosmosdb-nspkg";
+buildAzureCosmosdbPythonPackage rec {
   version = "2.0.2";
+  pname = "azure-cosmosdb-nspkg";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "acf691e692818d9a65c653c7a3485eb8e35c0bdc496bba652e5ea3905ba09cd8";
+    sha256 = "1n4wl1dr18sy5rjvlss9vh5mrqxqbr4a7iskqrjrm3c1jbk93xmc";
   };
 
-  propagatedBuildInputs = [
-    azure-nspkg
-  ];
+  propagatedBuildInputs = [ azure-nspkg ];
 
-  # has no tests
   doCheck = false;
 
   meta = with lib; {
     description = "This is the Microsoft Azure CosmosDB namespace package";
-    homepage = https://github.com/Azure/azure-cosmos-table-python/tree/master/azure-cosmosdb-nspkg;
+    homepage = "https://github.com/Azure/azure-sdk-for-python";
     license = licenses.mit;
-    maintainers = with maintainers; [ mwilsoninsight ];
+    maintainers = with maintainers; [ mwilsoninsight jonringer ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5413b92bb517..2f13ea811850 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -296,8 +296,6 @@ in {
 
   azure-mgmt-advisor = callPackage ../development/python-modules/azure-mgmt-advisor { };
 
-  azure-mgmt-advisor = callPackage ../development/python-modules/azure-mgmt-advisor { };
-
   azure-mgmt-applicationinsights = callPackage ../development/python-modules/azure-mgmt-applicationinsights { };
 
   azure-mgmt-authorization = callPackage ../development/python-modules/azure-mgmt-authorization { };
