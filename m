From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] python3Packages.azure-common: fix namespace
Date: Fri, 21 Jun 2019 11:38:14 +0000
Message-ID: <63612.patch.ceed696c0735@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/ceed696c073567490c789dcc42787bd7c95551f6
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-common/default.nix   | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/azure-common/default.nix b/pkgs/development/python-modules/azure-common/default.nix
index 3b25ce6bcfbd..4113e224b249 100644
--- a/pkgs/development/python-modules/azure-common/default.nix
+++ b/pkgs/development/python-modules/azure-common/default.nix
@@ -1,13 +1,13 @@
-{ pkgs
-, buildPythonPackage
+{ buildAzurePythonPackage
 , fetchPypi
-, azure-nspkg
+, lib
+, isPy3k
 , isPyPy
 , python
-, isPy3k
+, azure-nspkg
 }:
 
-buildPythonPackage rec {
+buildAzurePythonPackage rec {
   version = "1.1.21";
   pname = "azure-common";
   disabled = isPyPy;
@@ -18,20 +18,15 @@ buildPythonPackage rec {
     sha256 = "25d696d2affbf5fe9b13aebe66271fce545e673e7e1eeaaec2d73599ba639d63";
   };
 
-  propagatedBuildInputs = [
-    azure-nspkg
-  ];
+  propagatedBuildInputs = lib.optionals (!isPy3k) [ azure-nspkg ];
 
-  postInstall = if isPy3k then "" else ''
-    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
-  '';
 
-  doCheck = false;
+  checkPhase = "python -c 'import azure.common; print(azure.common.__version__)'";
 
-  meta = with pkgs.lib; {
+  meta = with lib; {
     description = "This is the Microsoft Azure common code";
-    homepage = https://github.com/Azure/azure-sdk-for-python/tree/master/azure-common;
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/core/azure-common";
     license = licenses.mit;
-    maintainers = with maintainers; [ olcai mwilsoninsight ];
+    maintainers = with maintainers; [ olcai mwilsoninsight jonringer ];
   };
 }
