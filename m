From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] pythonPackage.azure-datalake-store: init at 0.0.46
Date: Fri, 21 Jun 2019 11:38:32 +0000
Message-ID: <63612.patch.b0e3c55c716b@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/b0e3c55c716beb2307939dc712cf4968bfa44bef
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-datalake-store/default.nix          | 32 +++++++------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/azure-datalake-store/default.nix b/pkgs/development/python-modules/azure-datalake-store/default.nix
index 508fa8bf87ec..22b6f9baf554 100644
--- a/pkgs/development/python-modules/azure-datalake-store/default.nix
+++ b/pkgs/development/python-modules/azure-datalake-store/default.nix
@@ -1,39 +1,31 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, requests
+{ lib, buildAzurePythonPackage, fetchPypi, python, isPy27
+, cffi
 , adal
-, azure-common
-, futures
+, requests
 , pathlib2
-, isPy3k
+, futures
+, azure-nspkg
 }:
 
-buildPythonPackage rec {
+buildAzurePythonPackage rec {
+  version = "0.0.46";
   pname = "azure-datalake-store";
-  version = "0.0.45";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1k2wkpdv30wjmi53zdcsa5xfqw8gyak39na73ja6rb7wy8196wbd";
+    sha256 = "0hw5nlx77h2c3sis6bvlsplc311b63jzn9mr7bh2864a23p61iav";
   };
 
-  propagatedBuildInputs = [
-    requests
-    adal
-    azure-common
-  ] ++ lib.optionals (!isPy3k) [
-    futures
-    pathlib2
-  ];
+  propagatedBuildInputs = [ cffi adal requests ]
+    ++ lib.optionals isPy27 [ pathlib2 futures azure-nspkg ];
 
-  # has no tests
+  # These tests require a provisioned azure-datalake-store service
   doCheck = false;
 
   meta = with lib; {
     description = "This project is the Python filesystem library for Azure Data Lake Store";
     homepage = https://docs.microsoft.com/en-us/python/api/overview/azure/data-lake-store?view=azure-python;
     license = licenses.mit;
-    maintainers = with maintainers; [ mwilsoninsight ];
+    maintainers = with maintainers; [ mwilsoninsight jonringer ];
   };
 }
