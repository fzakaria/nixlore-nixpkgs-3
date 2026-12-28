From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebridge-config-ui-x: 5.30.2 -> 5.31.0
Date: Mon, 28 Dec 2026 21:27:04 +0000
Message-ID: <608670.patch.e48a32fa29d4@nixpkgs.nixlore.dev>
In-Reply-To: <608670@nixpkgs.nixlore.dev>
References: <608670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608670/commits/e48a32fa29d48ced38170d63883d6c6c40150b02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebridge-config-ui-x/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
index ce74880842bf..1fcb1ba4b8e9 100644
--- a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
+++ b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
@@ -14,23 +14,23 @@
 
 buildNpmPackage.override { nodejs = nodejs_24; } (finalAttrs: {
   pname = "homebridge-config-ui-x";
-  version = "5.30.2";
+  version = "5.31.0";
 
   src = fetchFromGitHub {
     owner = "homebridge";
     repo = "homebridge-config-ui-x";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tBTB90tbq0TiX8g/WTcd7GI8sCwt1VJZrpdTkf6uTIM=";
+    hash = "sha256-2Wbi9uyrwolYBTynWR773nADWjHe0UjC1caktJw3S3I=";
   };
 
   # Deps hash for the root package
-  npmDepsHash = "sha256-rFSeUY/vr187ydAkXsoKmaklcwCuAp4sN5oxsy1XueA=";
+  npmDepsHash = "sha256-9CQz332P/q8kzovkEZ6n/n9EX8K9fcdUaLjmnqGFDPA=";
 
   # Deps src and hash for ui subdirectory
   npmDeps_ui = fetchNpmDeps {
     name = "npm-deps-ui";
     src = "${finalAttrs.src}/ui";
-    hash = "sha256-R0hF6A3WiDm8H/esYNDSMU3kmzRmpZTOTNlcSO7WSOA=";
+    hash = "sha256-Ut5b7hJD2TkXlu/sUknQlfAJ80wN6O7ytR0Pip7t38c=";
   };
 
   # Need to also run npm ci in the ui subdirectory
