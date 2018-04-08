From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] pythonPackages.ldappool: move expression
Date: Sun, 08 Apr 2018 01:04:31 +0000
Message-ID: <38586.patch.966223e2aea3@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/966223e2aea373e2b1ffda5e7d7ea47f63a7d77f
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f14c9ae8837ce1349b6a08edf8a033ec2f653164)
---
 .../python-modules/ldappool/default.nix          | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/ldappool/default.nix b/pkgs/development/python-modules/ldappool/default.nix
index 58ca72a3dc98..83a731936a89 100644
--- a/pkgs/development/python-modules/ldappool/default.nix
+++ b/pkgs/development/python-modules/ldappool/default.nix
@@ -1,9 +1,8 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k
-, pbr, ldap, fixtures, testresources, testtools }:
+{ lib, buildPythonPackage, fetchPypi, isPy3k }:
 
 buildPythonPackage rec {
   name = "ldappool-${version}";
-  version = "2.2.0";
+  version = "1.0";
 
   src = fetchPypi {
     pname = "ldappool";
@@ -11,15 +10,10 @@ buildPythonPackage rec {
     sha256 = "1akmzf51cjfvmd0nvvm562z1w9vq45zsx6fa72kraqgsgxhnrhqz";
   };
 
-  nativeBuildInputs = [ pbr ];
-
-  propagatedBuildInputs = [ ldap ];
-
-  checkInputs = [ fixtures testresources testtools ];
+  # Judging from SyntaxError
+  disabled = isPy3k;
 
   meta = with lib; {
-    description = "A simple connector pool for python-ldap";
-    homepage = https://git.openstack.org/cgit/openstack/ldappool;
-    license = licenses.mpl20;
+    homepage = "https://github.com/mozilla-services/ldappool";
   };
 }
