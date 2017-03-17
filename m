From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] terragrunt: Set the version variable properly
Date: Fri, 17 Mar 2017 07:50:53 +0000
Message-ID: <23978.patch.3357197e9eb5@nixpkgs.nixlore.dev>
In-Reply-To: <23978@nixpkgs.nixlore.dev>
References: <23978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23978/commits/3357197e9eb5f7cbf0f313022dfd3c92b8c5b6f0
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terragrunt/0.9.8.nix   | 4 ++++
 pkgs/applications/networking/cluster/terragrunt/default.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terragrunt/0.9.8.nix b/pkgs/applications/networking/cluster/terragrunt/0.9.8.nix
index 54ca1a9d7d0f..ec13cbe35bca 100644
--- a/pkgs/applications/networking/cluster/terragrunt/0.9.8.nix
+++ b/pkgs/applications/networking/cluster/terragrunt/0.9.8.nix
@@ -17,6 +17,10 @@ buildGoPackage rec {
 
   buildInputs = [ makeWrapper ];
 
+  preBuild = ''
+    buildFlagsArray+=("-ldflags" "-X main.VERSION=v${version}")
+  '';
+
   postInstall = ''
     wrapProgram $bin/bin/terragrunt \
       --set TERRAGRUNT_TFPATH ${lib.getBin terraform}/bin/terraform
diff --git a/pkgs/applications/networking/cluster/terragrunt/default.nix b/pkgs/applications/networking/cluster/terragrunt/default.nix
index e2641b2d6571..28fc7fcc6662 100644
--- a/pkgs/applications/networking/cluster/terragrunt/default.nix
+++ b/pkgs/applications/networking/cluster/terragrunt/default.nix
@@ -17,6 +17,10 @@ buildGoPackage rec {
 
   buildInputs = [ makeWrapper ];
 
+  preBuild = ''
+    buildFlagsArray+=("-ldflags" "-X main.VERSION=v${version}")
+  '';
+
   postInstall = ''
     wrapProgram $bin/bin/terragrunt \
       --set TERRAGRUNT_TFPATH ${lib.getBin terraform}/bin/terraform
