From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harper: 3.3.0 -> 3.5.0
Date: Wed, 30 Dec 2026 00:24:38 +0000
Message-ID: <609212.patch.bf8c3dac8e8f@nixpkgs.nixlore.dev>
In-Reply-To: <609212@nixpkgs.nixlore.dev>
References: <609212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609212/commits/bf8c3dac8e8f69e1062c0724a98381ebfcfab0fe
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/Automattic/harper/releases/tag/v3.4.0
https://github.com/Automattic/harper/releases/tag/v3.5.0

Diff: https://github.com/Automattic/harper/compare/v3.3.0...v3.5.0
---
 .../vscode/extensions/elijah-potter.harper/default.nix      | 2 +-
 pkgs/by-name/ha/harper/package.nix                          | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
index 20182bd1ffcd..bd51b553d496 100644
--- a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
@@ -18,7 +18,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     # it does not matter which binary is fetched. Using only a single
     # hash makes this easier to maintain.
     arch = "linux-x64";
-    hash = "sha256-zANHyrwcpfSLsp32dohZPZjn/MzvKT/jJvxtvw7ovAU=";
+    hash = "sha256-JhOEp5kPzV1mMJlmAM2taHy5xKMejaxSF/dPACFDaQg=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix
index 02f9957dd2dd..126663300838 100644
--- a/pkgs/by-name/ha/harper/package.nix
+++ b/pkgs/by-name/ha/harper/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "harper";
-  version = "3.3.0";
+  version = "3.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Automattic";
     repo = "harper";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K8vtXq3Zf7PKsFZoErXA6zs5yIhqlzFk1E9W0dLrcC0=";
+    hash = "sha256-ECvpyu/be4GYzWPd3FHvBuY5EQYZST+jilUMX0Oj5b8=";
   };
 
-  cargoHash = "sha256-xL6O9bWa4YjepFD9moXqQveF8QqQzYzHqc/Z36S1Fag=";
+  cargoHash = "sha256-1KmwlAf0kAaN/wFYZw+bnBhysxBX7SwR1O4b92S7CtA=";
 
   cargoBuildFlags = [
     "--package=harper-cli"
