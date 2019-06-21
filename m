From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] pythonPackages.azure-cosmosdb-table: init at 1.0.5
Date: Fri, 21 Jun 2019 11:38:29 +0000
Message-ID: <63612.patch.a2fc5e253d7d@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/a2fc5e253d7dc63834e0c4e8c931e544774826aa
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-cosmosdb-table/default.nix          | 34 ++++++++++---------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/azure-cosmosdb-table/default.nix b/pkgs/development/python-modules/azure-cosmosdb-table/default.nix
index 6a5d54b82989..345b4f51c4e9 100644
--- a/pkgs/development/python-modules/azure-cosmosdb-table/default.nix
+++ b/pkgs/development/python-modules/azure-cosmosdb-table/default.nix
@@ -1,39 +1,41 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, cryptography
+{ lib, buildAzureCosmosdbPythonPackage, fetchPypi, isPy3k
 , azure-common
-, azure-storage-common
 , azure-cosmosdb-nspkg
+, azure-nspkg
+, azure-storage-common
+, cryptography
+, dateutil
 , futures
-, isPy3k
+, requests
+, vcrpy
 }:
 
-buildPythonPackage rec {
-  pname = "azure-cosmosdb-table";
+buildAzureCosmosdbPythonPackage rec {
   version = "1.0.5";
+  pname = "azure-cosmosdb-table";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4a34c2c792036afc2a3811f4440ab967351e9ceee6542cc96453b63c678c0145";
+    sha256 = "0i81iikkrdjkck4jqm76xsf1wdb7p4549x0i70mgqsh3jb3w4d2a";
   };
 
   propagatedBuildInputs = [
-    cryptography
     azure-common
-    azure-storage-common
     azure-cosmosdb-nspkg
-  ] ++ lib.optionals (!isPy3k) [
-    futures
-  ];
+    azure-nspkg
+    azure-storage-common
+    cryptography
+    dateutil
+    requests
+  ] ++ lib.optionals (!isPy3k) [ futures ];
 
-  # has no tests
+  # tests are weird with namespace packages
   doCheck = false;
 
   meta = with lib; {
     description = "This is the Microsoft Azure Log Analytics Client Library";
     homepage = https://docs.microsoft.com/en-us/python/api/overview/azure/cosmosdb?view=azure-python;
     license = licenses.mit;
-    maintainers = with maintainers; [ mwilsoninsight ];
+    maintainers = with maintainers; [ mwilsoninsight jonringer ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f13ea811850..99d073a05f61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -251,7 +251,7 @@ in {
         '';
       postInstall =
         if isPy3k then pkgs.lib.concatMapStrings
-          (namespace: ''rm -f "$out/${python.sitePackages}/${namespace}/__init__.py"'')
+          (namespace: ''rm -f "$out/${python.sitePackages}/${namespace}/__init__.py";'')
           (namespaceDirs namespaces)
         else pkgs.lib.concatMapStrings
           (namespace: ''
