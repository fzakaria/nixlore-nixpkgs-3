From: "scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wip - need help to fix calling a set not a function failure
Date: Thu, 04 Apr 2019 16:33:06 +0000
Message-ID: <58973.patch.16726ddacc95@nixpkgs.nixlore.dev>
In-Reply-To: <58973@nixpkgs.nixlore.dev>
References: <58973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58973/commits/16726ddacc957fc62f0870d6acdc3300a94cdae0
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/singularity/generic.nix     | 16 +++++++++++-----
 .../singularity/singularity_2_6_1.nix          | 18 ++++--------------
 .../singularity/singularity_3_0_1.nix          | 18 +++++-------------
 pkgs/top-level/all-packages.nix                |  2 +-
 4 files changed, 21 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index dd23de9ae204..16ca69779d6c 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -1,4 +1,4 @@
-{stdenv
+{ stdenv
 , removeReferencesTo
 , lib
 , fetchgit
@@ -13,18 +13,24 @@
 , squashfsTools
 , buildGoPackage
 
+
 # Attributes inherit from specific versions
 , version
-, src
+, sha256
 }:
 
 with lib;
 
 buildGoPackage rec {
-    
+  inherit version;
   name = "singularity-${version}";
-
-  inherit src;
+  
+  src = fetchFromGitHub {
+    owner = "sylabs";
+    repo = "singularity";
+    rev = "v${version}";
+    inherit sha256;
+  };
 
   goPackagePath = "github.com/sylabs/singularity";
   goDeps = ./deps.nix;
diff --git a/pkgs/applications/virtualization/singularity/singularity_2_6_1.nix b/pkgs/applications/virtualization/singularity/singularity_2_6_1.nix
index 8732d30c87de..380e8b6cc9cd 100644
--- a/pkgs/applications/virtualization/singularity/singularity_2_6_1.nix
+++ b/pkgs/applications/virtualization/singularity/singularity_2_6_1.nix
@@ -1,16 +1,6 @@
-{ stdenv, callPackage, fetchurl, ... } @ args:
+{ callPackage, ... } @ args:
 
-callPackage ./generic.nix (args // rec {
-
-  name = "singularity-${version}";
-  
+callPackage ./generic.nix (args {
   version = "2.6.1";
-
-  src = fetchFromGitHub {
-    owner = "sylabs";
-    repo = "singularity";
-    rev = "v${version}";
-    sha256 = "1wpsd0il2ipa2n5cnbj8dzs095jycdryq2rx62kikbq7ahzz4fsi";
-  };
-
-}
+  sha256 = "1wpsd0il2ipa2n5cnbj8dzs095jycdryq2rx62kikbq7ahzz4fsi";  
+})
diff --git a/pkgs/applications/virtualization/singularity/singularity_3_0_1.nix b/pkgs/applications/virtualization/singularity/singularity_3_0_1.nix
index cad5d9769f87..c22f8d61dcc0 100644
--- a/pkgs/applications/virtualization/singularity/singularity_3_0_1.nix
+++ b/pkgs/applications/virtualization/singularity/singularity_3_0_1.nix
@@ -1,14 +1,6 @@
-{ stdenv, callPackage, fetchurl, ... } @ args:
+{ callPackage, ... } @ args:
 
-callPackage ./generic.nix (args // rec {
-
-version = "3.0.1";
-
-src = fetchFromGitHub {
-    owner = "sylabs";
-    repo = "singularity";
-    rev = "v${version}";
-    sha256 = "1wpsd0il2ipa2n5cnbj8dzs095jycdryq2rx62kikbq7ahzz4fsi";
-  };
-  
-}
\ No newline at end of file
+callPackage ./generic.nix (args {
+  version = "3.0.1";
+  sha256 = "1wpsd0il2ipa2n5cnbj8dzs095jycdryq2rx62kikbq7ahzz4fsi";  
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00f3618f55d1..93b53d76fee4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17896,7 +17896,7 @@ in
     go = go_1_11;
   };
   
-  singularity_3_0_1 = callPackage ../applications/virtualization/singularity_3_0_1.nix {
+  singularity_3_0_1 = callPackage ../applications/virtualization/singularity/singularity_3_0_1.nix {
     # XXX: the build is finding references to Go when compiled with go v1.12
     go = go_1_11;
   };
