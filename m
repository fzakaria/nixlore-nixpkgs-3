From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] pythonPackages.azure-mgmt-resource: 2.1.0 -> 2.2.0
Date: Fri, 21 Jun 2019 11:38:22 +0000
Message-ID: <63612.patch.a410df433862@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/a410df4338625e793b0efa7ab5a6847abc74ed7b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-resource/default.nix           | 36 +++++++++----------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-resource/default.nix b/pkgs/development/python-modules/azure-mgmt-resource/default.nix
index 3689f85f2250..487c12ae4878 100644
--- a/pkgs/development/python-modules/azure-mgmt-resource/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-resource/default.nix
@@ -1,36 +1,34 @@
-{ pkgs
-, buildPythonPackage
-, fetchPypi
-, python
+{ lib, buildAzureMgmtPythonPackage, fetchPypi, isPy3k, python
+, azure-common
 , azure-mgmt-common
-, isPy3k
+, azure-mgmt-nspkg
+, msrest
+, msrestazure
 }:
 
-
-buildPythonPackage rec {
-  version = "2.1.0";
+buildAzureMgmtPythonPackage rec {
+  version = "2.2.0";
   pname = "azure-mgmt-resource";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "aef8573066026db04ed3e7c5e727904e42f6462b6421c2e8a3646e4c4f8128be";
+    sha256 = "173pxgly95dwblp4nj4l70zb0gasibgcjmcynxwa5282plynhgdw";
   };
 
-  postInstall = if isPy3k then "" else ''
-    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
-    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/mgmt/__init__.py
-  '';
-
-  propagatedBuildInputs = [ azure-mgmt-common ];
+  propagatedBuildInputs = [
+    azure-common
+    msrest
+    msrestazure
+  ] ++ lib.optional (!isPy3k) azure-mgmt-nspkg;
 
   # has no tests
   doCheck = false;
 
-  meta = with pkgs.lib; {
-    description = "Microsoft Azure SDK for Python";
-    homepage = https://docs.microsoft.com/en-us/python/api/overview/azure/resources?view=azure-python;
+  meta = with lib; {
+    description = "Microsoft Azure Resource Management Client Library";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/resources/azure-mgmt-resource";
     license = licenses.mit;
-    maintainers = with maintainers; [ olcai mwilsoninsight ];
+    maintainers = with maintainers; [ olcai mwilsoninsight jonringer ];
   };
 }
