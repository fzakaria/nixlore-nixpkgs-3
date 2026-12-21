From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient: 2.1.1 -> 2.1.2
Date: Mon, 21 Dec 2026 12:26:30 +0000
Message-ID: <605493.patch.2ebe38b4880e@nixpkgs.nixlore.dev>
In-Reply-To: <605493@nixpkgs.nixlore.dev>
References: <605493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605493/commits/2ebe38b4880eac4782372ab0dbe43d27d3385be3
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient-cli/package.nix | 2 +-
 pkgs/by-name/gr/gradient/package.nix     | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/gradient-cli/package.nix b/pkgs/by-name/gr/gradient-cli/package.nix
index c87f6d53737d..21499a5c2544 100644
--- a/pkgs/by-name/gr/gradient-cli/package.nix
+++ b/pkgs/by-name/gr/gradient-cli/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-n2oYL1EGgcaWoND0dcYu8L6sVoIYK1lAUKNP2d7yq7U=";
+  cargoHash = "sha256-ZULOzJb0ldt4rEELsduIcrkSj8KpF1+XtriQNSDKubI=";
 
   buildFeatures = [ "nix" ] ++ lib.optional withEval "eval";
 
diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index bfc409b9e43d..979120dfee80 100644
--- a/pkgs/by-name/gr/gradient/package.nix
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -20,19 +20,19 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gradient";
-  version = "2.1.1";
+  version = "2.1.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "wavelens";
     repo = "gradient";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-usf5xA2B4Nz67wK95fdq4G+E7Ud1RUtp/GmuQWeeuEc=";
+    hash = "sha256-qzLQKFOcMR9WzpyHwIJz9Z+6qc26JgRTAdTfjuXdHWs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  cargoHash = "sha256-niu8EJHWxpoaCfk1uTIXtXXe/v25eKJPDuOkq9cho6w=";
+  cargoHash = "sha256-S2NIBmoNwrq1abBzhuNyOjWcsURTKrhXEjni8bNg3V0=";
 
   nativeBuildInputs = [
     pkg-config
