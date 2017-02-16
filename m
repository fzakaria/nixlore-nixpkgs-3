From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dateutil: change name, and license
Date: Thu, 16 Feb 2017 15:54:13 +0000
Message-ID: <22870.patch.88144373a738@nixpkgs.nixlore.dev>
In-Reply-To: <22870@nixpkgs.nixlore.dev>
References: <22870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22870/commits/88144373a738fa3a88712cbd11c486c71e834f70
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dateutil module should be called python-dateutil. Its license is bsd3
also, use `six` rather than `self.six` as package dependency
---
 pkgs/top-level/python-packages.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bbd7dfaa07b..0474240e249c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5929,20 +5929,22 @@ in {
   };
 
   dateutil = buildPythonPackage (rec {
-    name = "dateutil-${version}";
     version = "2.5.3";
+    pname = "python-dateutil";
+    name = "${pname}-${version}";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/python-dateutil/python-${name}.tar.gz";
+    src = fetchPypi {
+      inherit pname version;
       sha256 = "1v9j9fmf8g911yg6k01xa2db6dx3wv73zkk7fncsj7vagjqgs20l";
     };
 
-    propagatedBuildInputs = with self; [ self.six ];
+    propagatedBuildInputs = with self; [ six ];
 
     meta = {
       description = "Powerful extensions to the standard datetime module";
       homepage = http://pypi.python.org/pypi/python-dateutil;
-      license = "BSD-style";
+      maintainers = with maintainers; [ vrthra ];
+      license = licenses.bsd3;
     };
   });
 
