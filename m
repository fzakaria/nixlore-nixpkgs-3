From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] pythonPackages.azure-mgmt-network: 2.5.1 -> 3.0.0
Date: Fri, 21 Jun 2019 11:38:21 +0000
Message-ID: <63612.patch.43539bc858d0@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/43539bc858d0e51dcd2860b722a3a519119350a6
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-network/default.nix            | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-network/default.nix b/pkgs/development/python-modules/azure-mgmt-network/default.nix
index ad730774c5e5..81fa2dabfcc2 100644
--- a/pkgs/development/python-modules/azure-mgmt-network/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-network/default.nix
@@ -1,37 +1,33 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, azure-mgmt-common
-, python
-, isPy3k
+{ lib, buildAzureMgmtPythonPackage, fetchPypi, python, isPy3k
+, azure-common
+, azure-mgmt-nspkg
+, msrest
+, msrestazure
 }:
 
-buildPythonPackage rec {
-  version = "2.7.0";
+buildAzureMgmtPythonPackage rec {
+  version = "3.0.0";
   pname = "azure-mgmt-network";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "04z9f0nd2nh5miw81qahqrrz998l4yd328qcyx7bxg42a5f5v5jp";
+    sha256 = "05p59dpzy7akxwgqj11c15fmfqv6m86k4qqycfz37nk7qdclfzvv";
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
     description = "Microsoft Azure SDK for Python";
-    homepage = https://docs.microsoft.com/en-us/python/api/overview/azure/network?view=azure-python;
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/master/sdk/network/azure-mgmt-network";
     license = licenses.mit;
-    maintainers = with maintainers; [ olcai mwilsoninsight ];
+    maintainers = with maintainers; [ olcai mwilsoninsight jonringer ];
   };
 }
