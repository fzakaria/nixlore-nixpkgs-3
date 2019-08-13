From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.azure-storage-blob: 1.5.0 -> 2.0.1
Date: Tue, 13 Aug 2019 22:42:38 +0000
Message-ID: <66592.patch.4c420dfa1217@nixpkgs.nixlore.dev>
In-Reply-To: <66592@nixpkgs.nixlore.dev>
References: <66592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66592/commits/4c420dfa1217dc221b88bbf82d98a66217a31c51
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-storage-blob/default.nix          | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/azure-storage-blob/default.nix b/pkgs/development/python-modules/azure-storage-blob/default.nix
index 2c00d78a7188..2d8ee609fa3c 100644
--- a/pkgs/development/python-modules/azure-storage-blob/default.nix
+++ b/pkgs/development/python-modules/azure-storage-blob/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "azure-storage-blob";
-  version = "1.5.0";
+  version = "2.0.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f187a878e7a191f4e098159904f72b4146cf70e1aabaf6484ab4ba72fc6f252c";
+    sha256 = "0ckhhx3x0xvqqzs36d368z02fr2k23waazx0v2fjn8hqbnzilf4k";
   };
 
   propagatedBuildInputs = [
@@ -21,9 +21,6 @@ buildPythonPackage rec {
     azure-storage-common
   ] ++ lib.optional (!isPy3k) futures;
 
-  # has no tests
-  doCheck = false;
-
   meta = with lib; {
     description = "Client library for Microsoft Azure Storage services containing the blob service APIs";
     homepage = https://github.com/Azure/azure-storage-python/tree/master/azure-storage-blob;
