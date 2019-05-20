From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pythonPackages.python-otr: 1.2.0 -> 1.2.1
Date: Mon, 20 May 2019 17:00:31 +0000
Message-ID: <61756.patch.fdaa64c6da34@nixpkgs.nixlore.dev>
In-Reply-To: <61756@nixpkgs.nixlore.dev>
References: <61756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61756/commits/fdaa64c6da34f3581253e560332f82fb484ecb4d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-otr/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-otr/default.nix b/pkgs/development/python-modules/python-otr/default.nix
index 2b08bbffa450..3c0f31dff7b4 100644
--- a/pkgs/development/python-modules/python-otr/default.nix
+++ b/pkgs/development/python-modules/python-otr/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , buildPythonPackage
-, fetchFromGitHub
+, fetchPypi
 , isPy3k
 , zope_interface
 , cryptography
@@ -10,18 +10,18 @@
 
 buildPythonPackage rec {
   pname = "python-otr";
-  version = "1.2.0";
+  version = "1.2.1";
   disabled = isPy3k;
 
-  src = fetchFromGitHub {
-    owner = "AGProjects";
-    repo = pname;
-    rev = "release-${version}";
-    sha256 = "0p3b1n8jlxwd65gbk2k5007fkhdyjwcvr4982s42hncivxvabzzy";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-qKJcphUgJ0M1gMAHZNzkTsSzvHSBjPvQWBt5clNEH2k=";
   };
 
   propagatedBuildInputs = [ zope_interface cryptography application gmpy2 ];
 
+  doCheck = false;
+
   meta = with stdenv.lib; {
     description = "A pure python implementation of OTR";
     homepage = https://github.com/AGProjects/otr;
