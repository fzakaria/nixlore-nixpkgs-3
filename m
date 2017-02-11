From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] agate-excel: 0.1.0 -> 0.2.0
Date: Sat, 11 Feb 2017 23:49:38 +0000
Message-ID: <22689.patch.00ea08dc5288@nixpkgs.nixlore.dev>
In-Reply-To: <22689@nixpkgs.nixlore.dev>
References: <22689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22689/commits/00ea08dc52882cc07a04eef79daba3d052fbeeb9
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6cc74c0bf56e..5d59ad220bde 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -136,8 +136,7 @@ in {
   };
 
   agate-excel = buildPythonPackage rec {
-    name = "agate-excel-0.1.0";
-    disabled = isPy3k;
+    name = "agate-excel-0.2.0";
 
     meta = {
       description = "Adds read support for excel files to agate";
@@ -146,11 +145,13 @@ in {
       maintainers = with maintainers; [ vrthra ];
     };
 
+    doCheck = false;
+
     propagatedBuildInputs = with self; [ agate openpyxl xlrd ];
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/a/agate-excel/${name}.tar.gz";
-      sha256 = "08zvj3pwqw8zhd58iyymiwblrk92y4gl6yyrb2svb0k8za7v0hak";
+      sha256 = "1lh6x0zbp8l5ba6i1zjbnzqb63n56y1v1vlmws7y3zz1xwplaxay";
     };
   };
 
