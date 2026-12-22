From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yarn-zpm: 6.0.0-rc.24 -> 6.0.0-rc.25
Date: Tue, 22 Dec 2026 08:01:59 +0000
Message-ID: <605899.patch.54a189238de0@nixpkgs.nixlore.dev>
In-Reply-To: <605899@nixpkgs.nixlore.dev>
References: <605899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605899/commits/54a189238de0c00259d979455edc731399fc8d8f
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-zpm/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ya/yarn-zpm/package.nix b/pkgs/by-name/ya/yarn-zpm/package.nix
index 72617392d14c..bd187a94ab08 100644
--- a/pkgs/by-name/ya/yarn-zpm/package.nix
+++ b/pkgs/by-name/ya/yarn-zpm/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yarn-zpm";
-  version = "6.0.0-rc.24";
+  version = "6.0.0-rc.25";
 
   src = fetchFromGitHub {
     owner = "yarnpkg";
     repo = "zpm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k6Rm41y2eCUth3gwOmr2OuJ6ncbCAYxpxAObrqLK8TY=";
+    hash = "sha256-ZMDwhxNA5/FDFWVrHm/YbDuZlGmQFp4bWqueoFPLja0=";
   };
 
-  cargoHash = "sha256-k50inYT5gIZhq82SzScmIYztHlcfbx/Whqirp4VMXEU=";
+  cargoHash = "sha256-56rayRCIVIB7fvzm0D/ph5JHNU3ePGP6itX59XEY9Jo=";
 
   cargoBuildFlags = [ "--package=zpm" ];
   cargoTestFlags = [ "--package=zpm" ];
@@ -83,8 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
             nodeLinker: node-modules
             EOF
             export YARN_ENABLE_TELEMETRY=0
-            echo "26.14.0" > .node-version
-            yarn init
+            yarn init --no-node-version
             jq -e '.packageManager == "yarn@${finalAttrs.finalPackage.version}.local"' package.json
             jq '. + {workspaces: ["workspace-test"]}' package.json > package.json.tmp
             mv package.json.tmp package.json
