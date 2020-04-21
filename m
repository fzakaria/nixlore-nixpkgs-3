From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.stem: unbroken at 1.8.0
Date: Tue, 21 Apr 2020 00:04:01 +0000
Message-ID: <85642.patch.30e988fc0bf0@nixpkgs.nixlore.dev>
In-Reply-To: <85642@nixpkgs.nixlore.dev>
References: <85642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85642/commits/30e988fc0bf0d32ba17188210a20184bd3c4b8e1
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update has already been made on master.

The bug is just with the test suite on python 3.8 so we could just skip
the tests if preferred. See bug report:
<https://trac.torproject.org/projects/tor/ticket/30847>.
---
 pkgs/development/python-modules/stem/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/stem/default.nix b/pkgs/development/python-modules/stem/default.nix
index fbecbf58875e..4d4e75d5326d 100644
--- a/pkgs/development/python-modules/stem/default.nix
+++ b/pkgs/development/python-modules/stem/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "stem";
-  version = "1.7.1";
+  version = "1.8.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "18lc95pmc7i089nlsb06dsxyjl5wbhxfqgdxbjcia35ndh8z7sn9";
+    sha256 = "1hk8alc0r4m669ggngdfvryndd0fbx0w62sclcmg55af4ak8xd50";
   };
 
   postPatch = ''
@@ -26,6 +26,5 @@ buildPythonPackage rec {
     homepage = https://stem.torproject.org/;
     license = licenses.gpl3;
     maintainers = with maintainers; [ phreedom ];
-    broken = true;
   };
 }
