From: "Ben Knight" <benknight135@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] playwright: 1.65.1 -> 1.65.2
Date: Sat, 19 Dec 2026 13:28:12 +0000
Message-ID: <604656.patch.5d6c3d1f3f4a@nixpkgs.nixlore.dev>
In-Reply-To: <604656@nixpkgs.nixlore.dev>
References: <604656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604656/commits/5d6c3d1f3f4aed1e852be6991c744feb292e2315
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65b4d522f8d7adc1c69a7d8e51e7aff9e2ccbfe6)
---
 pkgs/development/web/playwright/driver.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 20e5b95cf342..ed3b68d65772 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -19,13 +19,13 @@ let
   throwSystem = throw "Unsupported system: ${system}";
   browsersJSON = (lib.importJSON ./browsers.json).browsers;
 
-  version = "1.65.1";
+  version = "1.65.2";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "playwright";
     rev = "v${version}";
-    hash = "sha256-nHgv+Fxw8JRv4MrUp9JLRMnSz8EeXb2yNOXjhUvP8ik=";
+    hash = "sha256-K4fYfy97KEOmuJ+QuhjNfdyvBXpQXFeUl3R7ebV+3nw=";
   };
 
   playwright = buildNpmPackage {
@@ -33,7 +33,7 @@ let
     inherit version src;
 
     sourceRoot = "${src.name}"; # update.sh depends on sourceRoot presence
-    npmDepsHash = "sha256-WFSmxRCEv1IQwLIzKh7GQ9LApNnh1kwifuTuDHAWXfM=";
+    npmDepsHash = "sha256-aNe1ExFxRM7zhDDPStyVHU+DCXECYDDS5GbwD4ia+Fo=";
 
     nativeBuildInputs = [
       cacert
