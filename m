From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] pythonPackages.application: use fetchPypi
Date: Mon, 20 May 2019 17:00:30 +0000
Message-ID: <61756.patch.eea6d99b33bb@nixpkgs.nixlore.dev>
In-Reply-To: <61756@nixpkgs.nixlore.dev>
References: <61756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61756/commits/eea6d99b33bb8157cbc3cae50a545179bc1325fe
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and fix the twisted logger
---
 .../python-modules/application/default.nix        | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/application/default.nix b/pkgs/development/python-modules/application/default.nix
index 654567cc23fc..17640aca9a5d 100644
--- a/pkgs/development/python-modules/application/default.nix
+++ b/pkgs/development/python-modules/application/default.nix
@@ -1,16 +1,21 @@
-{ lib, buildPythonPackage, fetchdarcs, zope_interface, isPy3k }:
+{ lib, buildPythonPackage, fetchPypi, zope_interface, isPy3k }:
 
 buildPythonPackage rec {
   pname = "python-application";
   version = "2.7.0";
   disabled = isPy3k;
 
-  src = fetchdarcs {
-    url = "http://devel.ag-projects.com/repositories/${pname}";
-    rev = "release-${version}";
-    sha256 = "1xpyk2v3naxkjhpyris58dxg1lxbraxgjd6f7w1sah5j0sk7psla";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-sf9415QDwbBE5dexSEJmPgraCys1dZV94gf7MG+TbdM=";
   };
 
+  patchPhase = ''
+    sed \
+      -e 's/    import twisted/    #import twisted/g' \
+      -i application/log/extensions/twisted/twisted.py
+  '';
+
   buildInputs = [ zope_interface ];
 
   meta = with lib; {
