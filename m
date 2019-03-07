From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers: introduce mkTerraformProvider
Date: Thu, 07 Mar 2019 14:47:33 +0000
Message-ID: <57026.patch.61b09910f5cc@nixpkgs.nixlore.dev>
In-Reply-To: <57026@nixpkgs.nixlore.dev>
References: <57026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57026/commits/61b09910f5ccaa488d9ee9c68c97097888989b42
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keep the code DRY, use the same defaults when building providers outside
of the nixpkgs tree
---
 .../cluster/terraform-providers/default.nix   | 33 ++++++++++---------
 .../terraform-providers/gandi/default.nix     | 10 ++----
 .../cluster/terraform-providers/generic.nix   | 13 ++++++++
 .../terraform-providers/ibm/default.nix       | 11 ++-----
 .../terraform-providers/libvirt/default.nix   | 10 ++----
 5 files changed, 39 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/terraform-providers/generic.nix

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 0922bd7b8a9f..12f660ff88d5 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -6,25 +6,26 @@
 let
   list = import ./data.nix;
 
+  # a generic plugin builder
+  mkTerraformProvider = callPackage ./generic.nix {};
+
   toDrv = data:
-    buildGoPackage rec {
+    let
       inherit (data) owner repo version sha256;
-      name = "${repo}-${version}";
-      goPackagePath = "github.com/${owner}/${repo}";
-      subPackages = [ "." ];
-      src = fetchFromGitHub {
-        inherit owner repo sha256;
-        rev = "v${version}";
+    in
+      mkTerraformProvider {
+        pname = repo;
+        version = version;
+        goPackagePath = "github.com/${owner}/${repo}";
+        src = fetchFromGitHub {
+          inherit owner repo sha256;
+          rev = "v${version}";
+        };
       };
-      
-
-      # Terraform allow checking the provider versions, but this breaks
-      # if the versions are not provided via file paths.
-      postBuild = "mv go/bin/${repo}{,_v${version}}";
-    };
 in
   {
-    gandi = callPackage ./gandi {};
-    ibm = callPackage ./ibm {};
-    libvirt = callPackage ./libvirt {};
+    inherit mkTerraformProvider;
+    gandi = callPackage ./gandi { inherit mkTerraformProvider; };
+    ibm = callPackage ./ibm { inherit mkTerraformProvider; };
+    libvirt = callPackage ./libvirt { inherit mkTerraformProvider; };
   } // lib.mapAttrs (n: v: toDrv v) list
diff --git a/pkgs/applications/networking/cluster/terraform-providers/gandi/default.nix b/pkgs/applications/networking/cluster/terraform-providers/gandi/default.nix
index 291698f3065f..c4536ca510df 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/gandi/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/gandi/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, buildGoPackage }:
-buildGoPackage rec {
-  name = "terraform-provider-gandi-${version}";
+{ stdenv, fetchFromGitHub, mkTerraformProvider }:
+mkTerraformProvider rec {
+  pname = "terraform-provider-gandi";
   version = "1.0.0";
 
   goPackagePath = "github.com/tiramiseb/terraform-provider-gandi";
@@ -13,10 +13,6 @@ buildGoPackage rec {
     sha256 = "0byydpqsimvnk11bh9iz8zlxbsmsk65w55pvkp18vjzqrhf4kyfv";
   };
 
-  # Terraform allow checking the provider versions, but this breaks
-  # if the versions are not provided via file paths.
-  postBuild = "mv go/bin/terraform-provider-gandi{,_v${version}}";
-
   meta = with stdenv.lib; {
     description = "Terraform provider for the Gandi LiveDNS service.";
     homepage = "https://github.com/tiramiseb/terraform-provider-gandi";
diff --git a/pkgs/applications/networking/cluster/terraform-providers/generic.nix b/pkgs/applications/networking/cluster/terraform-providers/generic.nix
new file mode 100644
index 000000000000..47838e88b681
--- /dev/null
+++ b/pkgs/applications/networking/cluster/terraform-providers/generic.nix
@@ -0,0 +1,13 @@
+{ buildGoPackage, src }:
+# A specialized buildGoPackage for the terraform provider plugins
+{ pname, version, ... }@attrs:
+buildGoPackage ({
+  name = "${pname}-${version}";
+
+  # Only build the provider
+  subPackages = [ "." ];
+
+  # Terraform allow checking the provider versions, but this breaks
+  # if the versions are not provided via file paths.
+  postBuild = "mv go/bin/${pname}{,_v${version}}";
+} // attrs)
diff --git a/pkgs/applications/networking/cluster/terraform-providers/ibm/default.nix b/pkgs/applications/networking/cluster/terraform-providers/ibm/default.nix
index fddf13795f3e..295a6a10c758 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/ibm/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/ibm/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, mkTerraformProvider, fetchFromGitHub }:
 
 #
 # USAGE:
@@ -10,12 +10,11 @@
 # https://github.com/IBM-Cloud/terraform-provider-ibm/tree/master/examples
 #
 
-buildGoPackage rec {
-  name = "terraform-provider-ibm-${version}";
+mkTerraformProvider rec {
+  pname = "terraform-provider-ibm";
   version = "0.11.1";
 
   goPackagePath = "github.com/terraform-providers/terraform-provider-ibm";
-  subPackages = [ "./" ];
 
   src = fetchFromGitHub {
     owner = "IBM-Cloud";
@@ -24,10 +23,6 @@ buildGoPackage rec {
     rev = "v${version}";
   };
 
-  # Terraform allow checking the provider versions, but this breaks
-  # if the versions are not provided via file paths.
-  postBuild = "mv go/bin/terraform-provider-ibm{,_v${version}}";
-
   meta = with stdenv.lib; {
     homepage = https://github.com/IBM-Cloud/terraform-provider-ibm;
     description = "Terraform provider is used to manage IBM Cloud resources.";
diff --git a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
index 96b5c8a0fa1f..41fc6342be21 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, libvirt, pkgconfig, makeWrapper, cdrtools }:
+{ stdenv, mkTerraformProvider, fetchFromGitHub, libvirt, pkgconfig, makeWrapper, cdrtools }:
 
 # USAGE:
 # install the following package globally or in nix-shell:
@@ -17,8 +17,8 @@
 # pick an example from (i.e ubuntu):
 # https://github.com/dmacvicar/terraform-provider-libvirt/tree/master/examples
 
-buildGoPackage rec {
-  name = "terraform-provider-libvirt-${version}";
+mkTerraformProvider rec {
+  pname = "terraform-provider-libvirt";
   version = "0.5.1";
 
   goPackagePath = "github.com/dmacvicar/terraform-provider-libvirt";
@@ -36,10 +36,6 @@ buildGoPackage rec {
   # and wrapped to terraform via deecb4c1aab780047d79978c636eeb879dd68630
   propagatedBuildInputs = [ cdrtools ];
 
-  # Terraform allow checking the provider versions, but this breaks
-  # if the versions are not provided via file paths.
-  postBuild = "mv go/bin/terraform-provider-libvirt{,_v${version}}";
-
   meta = with stdenv.lib; {
     homepage = https://github.com/dmacvicar/terraform-provider-libvirt;
     description = "Terraform provider for libvirt";
