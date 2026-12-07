From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/48] cdktn-cli: migrate to fetchGoModules
Date: Mon, 07 Dec 2026 12:51:11 +0000
Message-ID: <598753.patch.60b34f41e965@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/60b34f41e9652d798c1d61c1f4df28455f5f8f4f
X-GitHub-Login: Guelakais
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
