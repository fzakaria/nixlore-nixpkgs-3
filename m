From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] pythonPackages.azure-mgmt-compute: 4.4.0 -> 5.0.0
Date: Fri, 21 Jun 2019 11:38:20 +0000
Message-ID: <63612.patch.aa877dd14a44@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/aa877dd14a441465d81731854572c08fcfd8ca73
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-compute/default.nix            | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-compute/default.nix b/pkgs/development/python-modules/azure-mgmt-compute/default.nix
index 3df307242cf4..ceef26cc5317 100644
--- a/pkgs/development/python-modules/azure-mgmt-compute/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-compute/default.nix
@@ -1,37 +1,33 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, python
-, azure-mgmt-common
-, isPy3k
+{ lib, buildAzureMgmtPythonPackage, fetchPypi, isPy3k, python
+, azure-common
+, azure-mgmt-nspkg
+, msrest
+, msrestazure
 }:
 
-buildPythonPackage rec {
-  version = "5.0.0";
+buildAzureMgmtPythonPackage rec {
+  version = "6.0.0";
   pname = "azure-mgmt-compute";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "1zdypc8f825n60341ai2482rwgsc7l8dpr691j8hqz571l80y85w";
+    sha256 = "1j9zxvpi33y40cq1hlhkc89qwsvbjh9307w903rbdmi2nxr92gk0";
   };
 
-  postInstall = if isPy3k then "" else ''
-    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
-    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/mgmt/__init__.py
-  '';
-
   propagatedBuildInputs = [
-    azure-mgmt-common
-  ];
+    azure-common
+    msrest
+    msrestazure
+  ] ++ lib.optional (!isPy3k) azure-mgmt-nspkg;
 
   # has no tests
   doCheck = false;
 
   meta = with lib; {
     description = "This is the Microsoft Azure Compute Management Client Library";
-    homepage = https://github.com/Azure/azure-sdk-for-python/tree/master/azure-mgmt-compute;
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/compute/azure-mgmt-compute";
     license = licenses.mit;
-    maintainers = with maintainers; [ olcai mwilsoninsight ];
+    maintainers = with maintainers; [ olcai mwilsoninsight jonringer ];
   };
 }
