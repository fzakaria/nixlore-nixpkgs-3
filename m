From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] cdktn-cli: migrate to fetchGoModules
Date: Tue, 15 Dec 2026 01:12:57 +0000
Message-ID: <602594.patch.e65dbeac4f7f@nixpkgs.nixlore.dev>
In-Reply-To: <602594@nixpkgs.nixlore.dev>
References: <602594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602594/commits/e65dbeac4f7f3f1f64bd3bbaddf1cc235f10cc87
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cd/cdktn-cli/package.nix | 40 ++++++++++++---------------
 1 file changed, 18 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/cd/cdktn-cli/package.nix b/pkgs/by-name/cd/cdktn-cli/package.nix
index f3715eebaaa8..e7a1e235973a 100644
--- a/pkgs/by-name/cd/cdktn-cli/package.nix
+++ b/pkgs/by-name/cd/cdktn-cli/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
   stdenv,
-  buildGoModule,
   faketty,
   fetchFromGitHub,
+  fetchGoModules,
   fetchPnpmDeps,
   go,
   makeWrapper,
@@ -42,27 +42,23 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm = pnpm_10;
   };
 
-  hcl2json-go-modules =
-    (buildGoModule {
-      pname = "cdktn-hcl2json-go-modules";
-      inherit (finalAttrs) version src;
-      modRoot = "packages/@cdktn/hcl2json";
-      vendorHash = "sha256-OiKPq0CHkOxJaFzgsaNJ02tasvHtHWylmaPRPayJob4=";
-      proxyVendor = true;
-      doCheck = false;
-      env.GOWORK = "off";
-    }).goModules;
-
-  hcltools-go-modules =
-    (buildGoModule {
-      pname = "cdktn-hcltools-go-modules";
-      inherit (finalAttrs) version src;
-      modRoot = "packages/@cdktn/hcl-tools";
-      vendorHash = "sha256-orGxkYEQVtTKvXb7/FD/CLwqSINgBQFTF5arbR0xAvE=";
-      proxyVendor = true;
-      doCheck = false;
-      env.GOWORK = "off";
-    }).goModules;
+  hcl2json-go-modules = fetchGoModules {
+    pname = "cdktn-hcl2json-go-modules";
+    inherit (finalAttrs) version src;
+    modRoot = "packages/@cdktn/hcl2json";
+    hash = "sha256-OiKPq0CHkOxJaFzgsaNJ02tasvHtHWylmaPRPayJob4=";
+    proxyVendor = true;
+    env.GOWORK = "off";
+  };
+
+  hcltools-go-modules = fetchGoModules {
+    pname = "cdktn-hcltools-go-modules";
+    inherit (finalAttrs) version src;
+    modRoot = "packages/@cdktn/hcl-tools";
+    hash = "sha256-orGxkYEQVtTKvXb7/FD/CLwqSINgBQFTF5arbR0xAvE=";
+    proxyVendor = true;
+    env.GOWORK = "off";
+  };
 
   pnpmInstallFlags = [ "--shamefully-hoist" ];
   strictDeps = true;
