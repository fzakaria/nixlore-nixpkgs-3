From: "Vlad Artamonov" <742047+vladdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botocore,boto3,awscli: 1.13.2->1.13.37,1.10.1->1.10.37,1.16.266->1.16.301
Date: Thu, 12 Dec 2019 20:37:54 +0000
Message-ID: <75573.patch.5838ccb6a7cb@nixpkgs.nixlore.dev>
In-Reply-To: <75573@nixpkgs.nixlore.dev>
References: <75573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75573/commits/5838ccb6a7cb0f82a80cae749f128e907b2b4c25
X-GitHub-Login: vladdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3/default.nix    |  4 ++--
 pkgs/development/python-modules/botocore/default.nix | 10 ++++++++--
 pkgs/tools/admin/awscli/default.nix                  |  4 ++--
 3 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index 724fc80f141f..350ba5c2e6c7 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -13,11 +13,11 @@
 
 buildPythonPackage rec {
   pname =  "boto3";
-  version = "1.10.1"; # N.B: if you change this, change botocore too
+  version = "1.10.37"; # N.B: if you change this, change botocore too
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2904bfb928116fea3a83247de6c3687eb9bf942d764e361f5574d5ac11be2ad3";
+    sha256 = "078rb1pkxkpxr1pi7jff88h07z841xh00g7fagbk47n8zgx1ihbx";
   };
 
   propagatedBuildInputs = [ botocore jmespath s3transfer ] ++ lib.optionals (!isPy3k) [ futures ];
diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 50504257c64e..e3d76e48aa2b 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "botocore";
-  version = "1.13.2"; # N.B: if you change this, change boto3 and awscli to a matching version
+  version = "1.13.37"; # N.B: if you change this, change boto3 and awscli to a matching version
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "8223485841ef4731a5d4943a733295ba69d0005c4ae64c468308cc07f6960d39";
+    sha256 = "1c0czyxx2a8h03r7psir00ifwdkapldrk3wd27b88dw2b1dv5v6d";
   };
 
   outputs = [ "out" "dev" ];
@@ -32,6 +32,12 @@ buildPythonPackage rec {
 
   checkInputs = [ mock nose ];
 
+  # current nixpkgs come with python-dateutil 2.8.1
+  prePatch = ''
+    substituteInPlace setup.py \
+      --replace "python-dateutil>=2.1,<2.8.1" "python-dateutil>=2.1" \
+  '';
+
   checkPhase = ''
     nosetests -v
   '';
diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index 1f327e7ed551..ebc88d051431 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -19,11 +19,11 @@ let
 
 in py.pkgs.buildPythonApplication rec {
   pname = "awscli";
-  version = "1.16.266"; # N.B: if you change this, change botocore to a matching version too
+  version = "1.16.301"; # N.B: if you change this, change botocore to a matching version too
 
   src = py.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "9c59a5ca805f467669d471b29550ecafafb9b380a4a6926a9f8866f71cd4f7be";
+    sha256 = "1bpjgf2ln9pj9f3mfr2pv2qvi9vkbljw43pz3c4qxdkgh3n8l496";
   };
 
   # No tests included
