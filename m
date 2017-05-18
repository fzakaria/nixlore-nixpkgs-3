From: "Unai Zalakain" <unai@gisa-elkartea.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rarfile: 2.6 -> 3.0
Date: Thu, 18 May 2017 10:49:24 +0000
Message-ID: <25885.patch.f42103317bd4@nixpkgs.nixlore.dev>
In-Reply-To: <25885@nixpkgs.nixlore.dev>
References: <25885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25885/commits/f42103317bd4f37ecdec4541b18b78a633ebc9d9
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1516ccaa94f5..2961560e8b10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2620,16 +2620,18 @@ in {
   };
 
   rarfile = self.buildPythonPackage rec {
-    name = "rarfile-2.6";
+    name = "rarfile-${version}";
+    version = "3.0";
 
     src = pkgs.fetchurl {
-      url = "mirror://pypi/r/rarfile/rarfile-2.6.tar.gz";
-      sha256 = "326700c5450cfb367f612e918866ea27551bac02f4656f340003c88873fa1a56";
+      url = "mirror://pypi/r/rarfile/${name}.tar.gz";
+      sha256 = "0dbcqvyxc3ji38hgkxy529s3sw74sfz7idp0rc3lay9n7fg405p8";
     };
 
     meta = {
       description = "rarfile - RAR archive reader for Python";
       homepage = https://github.com/markokr/rarfile;
+      license = licenses.isc;
     };
   };
 
