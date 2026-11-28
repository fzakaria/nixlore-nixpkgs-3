From: "Ben Knight" <benknight135@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] playwright: 1.65.1 -> 1.65.2
Date: Sat, 28 Nov 2026 12:04:22 +0000
Message-ID: <594554.patch.65b4d522f8d7@nixpkgs.nixlore.dev>
In-Reply-To: <594554@nixpkgs.nixlore.dev>
References: <594554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594554/commits/65b4d522f8d7adc1c69a7d8e51e7aff9e2ccbfe6
X-GitHub-Login: benknight135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128120422.sJ46Q7DgcBZfpDp1O5NTgYWrCWTq-o9CKL7eF1h4ycE@z>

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
