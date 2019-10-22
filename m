From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.minio: 4.0.17 -> 5.0.1
Date: Tue, 22 Oct 2019 15:03:10 +0000
Message-ID: <71683.patch.d15544848710@nixpkgs.nixlore.dev>
In-Reply-To: <71683@nixpkgs.nixlore.dev>
References: <71683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71683/commits/d15544848710e90a94f3b5aaca2829f032195588
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/minio/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/minio/default.nix b/pkgs/development/python-modules/minio/default.nix
index 6aa5f46ed1f5..8efa0e30f78a 100644
--- a/pkgs/development/python-modules/minio/default.nix
+++ b/pkgs/development/python-modules/minio/default.nix
@@ -1,19 +1,18 @@
 { lib, buildPythonPackage, isPy3k, fetchPypi
-, urllib3, python-dateutil , pytz, faker, mock, nose }:
+, urllib3, python-dateutil , pytz, faker, mock, nose, future }:
 
 buildPythonPackage rec {
   pname = "minio";
-  version = "4.0.21";
+  version = "5.0.1";
+  disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "35643f056b4d12e053fa7d8f40d98394ed7cc4d5d44ba53c9971e7428fd58e60";
+    sha256 = "0dgpw21gb6q7d2i9nkzqbxsiqpxzj95b20yb08rwmpsh0z5a2ywg";
   };
 
-  disabled = !isPy3k;
-
+  propagatedBuildInputs = [ future urllib3 python-dateutil pytz ];
   checkInputs = [ faker mock nose ];
-  propagatedBuildInputs = [ urllib3 python-dateutil pytz ];
 
   meta = with lib; {
     description = "Simple APIs to access any Amazon S3 compatible object storage server";
