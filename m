From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] terraform: move plugin index
Date: Fri, 01 Sep 2017 11:17:46 +0000
Message-ID: <28818.patch.e1e8e25597e7@nixpkgs.nixlore.dev>
In-Reply-To: <28818@nixpkgs.nixlore.dev>
References: <28818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28818/commits/e1e8e25597e75860cda50091525d3b0c7e3002f1
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/terraform/default.nix | 8 +-------
 .../networking/cluster/terraform/providers/default.nix    | 7 +++++++
 2 files changed, 8 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/terraform/providers/default.nix

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 8643159aa8fb..cc7a93bdb537 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -71,13 +71,7 @@ let
             };
     in withPlugins (_: []);
 
-  plugins = {
-    aws = import providers/aws.nix { inherit stdenv lib buildGoPackage fetchFromGitHub; };
-    azurerm = import providers/azurerm.nix { inherit stdenv lib buildGoPackage fetchFromGitHub; };
-    google = import providers/google.nix { inherit stdenv lib buildGoPackage fetchFromGitHub; };
-    kubernetes = import providers/kubernetes.nix { inherit stdenv lib buildGoPackage fetchFromGitHub; };
-    template = import providers/template.nix { inherit stdenv lib buildGoPackage fetchFromGitHub; };
-  };
+  plugins = import ./providers { inherit stdenv lib buildGoPackage fetchFromGitHub; };
 in {
   terraform_0_8_5 = generic {
     version = "0.8.5";
diff --git a/pkgs/applications/networking/cluster/terraform/providers/default.nix b/pkgs/applications/networking/cluster/terraform/providers/default.nix
new file mode 100644
index 000000000000..43244264c8be
--- /dev/null
+++ b/pkgs/applications/networking/cluster/terraform/providers/default.nix
@@ -0,0 +1,7 @@
+{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
+{
+  aws = import ./aws.nix { inherit stdenv lib buildGoPackage fetchFromGitHub; };
+  azurerm = import ./azurerm.nix { inherit stdenv lib buildGoPackage fetchFromGitHub; };
+  google = import ./google.nix { inherit stdenv lib buildGoPackage fetchFromGitHub; };
+  kubernetes = import ./kubernetes.nix { inherit stdenv lib buildGoPackage fetchFromGitHub; };
+}
