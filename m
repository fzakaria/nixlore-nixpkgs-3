From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] peru: 0.2.3 -> 1.0.1, fix build
Date: Tue, 16 Aug 2016 22:19:07 +0000
Message-ID: <17783.patch.2247f19658f9@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/2247f19658f934a639b0b091bdc70c9f89834f19
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01fafc088a7728814799a5f116443d55eb6b1740)
---
 .../version-management/peru/default.nix       | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/version-management/peru/default.nix b/pkgs/applications/version-management/peru/default.nix
index 40e7d2f18838..28df4f7fc312 100644
--- a/pkgs/applications/version-management/peru/default.nix
+++ b/pkgs/applications/version-management/peru/default.nix
@@ -1,24 +1,21 @@
-{ stdenv, fetchFromGitHub, python3Packages }:
+{ stdenv, fetchurl, python3Packages }:
 
 let 
-  version = "0.2.3"; 
-in
-
-python3Packages.buildPythonApplication rec {
-  
-  # Do not prefix name with python specific version identifier.
-  namePrefix = "";
+  pythonPackages = python3Packages;
+in pythonPackages.buildPythonApplication rec {
 
   name = "peru-${version}";
+  version = "1.0.1";
 
-  src = fetchFromGitHub {
-    owner = "buildinspace";
-    repo = "peru";
-    rev = "${version}";
-    sha256 = "04bnaly50qmzkj0shdag94n8vr3ggarlqdny5zdb8nh31fqgln8b";
+  src = fetchurl {
+    url = "mirror://pypi/p/peru/${name}.tar.gz";
+    sha256 = "d51771d4aa7e16119e46c39efd71b0a1a898607bf3fb7735fc688a64fc59cbf1";
   };
 
-  pythonPath = with python3Packages; [ pyyaml docopt ];
+  propagatedBuildInputs = with pythonPackages; [ pyyaml docopt ];
+
+  # No tests in archive
+  doCheck = false;
 
   meta = {
     homepage = https://github.com/buildinspace/peru;
