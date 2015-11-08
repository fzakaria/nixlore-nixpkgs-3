From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python: openpyxl: 2.2.6 -> 2.3.0
Date: Sun, 08 Nov 2015 22:30:17 +0000
Message-ID: <10905.patch.e35621c27b04@nixpkgs.nixlore.dev>
In-Reply-To: <10905@nixpkgs.nixlore.dev>
References: <10905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10905/commits/e35621c27b04073fe2b6b274625c65d598c21258
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 936e20529956..b583f5e7f583 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10494,23 +10494,23 @@ let
   };
 
   openpyxl = buildPythonPackage rec {
-    version = "2.2.6";
+    version = "2.3.0";
     name = "openpyxl-${version}";
 
     src = pkgs.fetchhg {
       url = "https://bitbucket.org/openpyxl/openpyxl";
       rev = "${version}";
-      sha256 = "159cg3njsybjdmwr0458qc5k0m7hbq41h3fczxflc0wnh7ancrdf";
+      sha256 = "1iisk6rfh9h5xb411kfyzkcab6fdnsx573i0d83wfn4csk4p3p4d";
     };
 
     buildInputs = with self; [ pytest ];
-    propagatedBuildInputs = with self; [ jdcal ];
+    propagatedBuildInputs = with self; [ jdcal et_xmlfile ];
 
     meta = {
       description = "A Python library to read/write Excel 2007 xlsx/xlsm files";
-      homepage = "https://openpyxl.readthedocs.org";
+      homepage = https://openpyxl.readthedocs.org;
       license = licenses.mit;
-      maintainers = with maintainers; [ lihop ];
+      maintainers = with maintainers; [ lihop sjourdois ];
       platforms = platforms.all;
     };
   };
