From: "desiderius" <didier@devroye.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.beautifulsoup4: 4.1.3 -> 4.4.0
Date: Tue, 08 Sep 2015 06:59:46 +0000
Message-ID: <9715.patch.9599e448213b@nixpkgs.nixlore.dev>
In-Reply-To: <9715@nixpkgs.nixlore.dev>
References: <9715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9715/commits/9599e448213b3a50358e8c3cd9d478bcba35ad51
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28940d135088..066d75ddf7f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -977,16 +977,13 @@ let
   });
 
   beautifulsoup4 = buildPythonPackage (rec {
-    name = "beautifulsoup4-4.1.3";
+    name = "beautifulsoup4-4.4.0";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/b/beautifulsoup4/${name}.tar.gz";
-      md5 = "f1481ed77336de77a2d8e5b061b6ad62";
+      sha256 = "1xhp57nr7aapn55wpk7i2kcv2cdamcn1parrm6dqnhv9iyl1vngs";
     };
 
-    # invalid command 'test'
-    doCheck = false;
-
     meta = {
       homepage = http://crummy.com/software/BeautifulSoup/bs4/;
       description = "HTML and XML parser";
@@ -995,7 +992,6 @@ let
     };
   });
 
-
   beaker = buildPythonPackage rec {
     name = "Beaker-1.6.4";
 
