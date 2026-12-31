From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ironcalc: 0.9.1 -> 0.10.0
Date: Thu, 31 Dec 2026 12:35:51 +0000
Message-ID: <609803.patch.f0ad84e0f876@nixpkgs.nixlore.dev>
In-Reply-To: <609803@nixpkgs.nixlore.dev>
References: <609803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609803/commits/f0ad84e0f8760e7cd1f2229f5945746b8b9769fe
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ir/ironcalc/frontend/frontend.nix | 2 +-
 pkgs/by-name/ir/ironcalc/frontend/workbook.nix | 2 +-
 pkgs/by-name/ir/ironcalc/nodejs.nix            | 2 +-
 pkgs/by-name/ir/ironcalc/package.nix           | 8 ++++----
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ir/ironcalc/frontend/frontend.nix b/pkgs/by-name/ir/ironcalc/frontend/frontend.nix
index 51daf418c645..982e8afc95d7 100644
--- a/pkgs/by-name/ir/ironcalc/frontend/frontend.nix
+++ b/pkgs/by-name/ir/ironcalc/frontend/frontend.nix
@@ -20,7 +20,7 @@ buildNpmPackage {
     chmod -R u+w ../../IronCalc
   '';
 
-  npmDepsHash = "sha256-MntYuLaw4svpAU+0JQE0GnKjLFfZnrdreUGbMdT2o+Y=";
+  npmDepsHash = "sha256-t8DK+J6QaejeKYH5frAsSZOmJR8l6Y2skhDzswacvoU=";
 
   preBuild = ''
     # wasm resolution fix
diff --git a/pkgs/by-name/ir/ironcalc/frontend/workbook.nix b/pkgs/by-name/ir/ironcalc/frontend/workbook.nix
index 6da5a68b7bff..705fe15fe800 100644
--- a/pkgs/by-name/ir/ironcalc/frontend/workbook.nix
+++ b/pkgs/by-name/ir/ironcalc/frontend/workbook.nix
@@ -14,7 +14,7 @@ buildNpmPackage {
     echo '{"name": "@ironcalc/wasm", "version": "${ironcalc.version}"}' > ../../bindings/wasm/pkg/package.json
   '';
 
-  npmDepsHash = "sha256-PEBcOScgBxcskT+vrjM8/MMhGAofYbTR2vN6gQLWRh4=";
+  npmDepsHash = "sha256-5mmIdqR2nGhjKO4Omx9HdKSUSzg4PmUl4Bv1ay+nLyw=";
 
   preConfigure = ''
     cp -rv ${ironcalc.wasm}/. ../../bindings/wasm/pkg/
diff --git a/pkgs/by-name/ir/ironcalc/nodejs.nix b/pkgs/by-name/ir/ironcalc/nodejs.nix
index f337b9a9cf11..901650a8720d 100644
--- a/pkgs/by-name/ir/ironcalc/nodejs.nix
+++ b/pkgs/by-name/ir/ironcalc/nodejs.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
   pnpmDeps = fetchPnpmDeps {
     inherit (ironcalc) src;
     pname = "ironcalc-nodejs";
-    hash = "sha256-qs+oGYjuCzLttjEQmWD4SLdSbWy+G7MCGSWre0m43oA=";
+    hash = "sha256-3RGBJtQJbqwtOvpVF3fWhp9BkWJDIl6B3qer9WIeFCo=";
     fetcherVersion = 5;
     preInstall = ''
       cd bindings/nodejs
diff --git a/pkgs/by-name/ir/ironcalc/package.nix b/pkgs/by-name/ir/ironcalc/package.nix
index d9f5a34ac769..15cb170e3228 100644
--- a/pkgs/by-name/ir/ironcalc/package.nix
+++ b/pkgs/by-name/ir/ironcalc/package.nix
@@ -19,16 +19,16 @@
 }:
 
 let
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "ironcalc";
     repo = "ironcalc";
     tag = "v${version}";
-    hash = "sha256-uC1ovWBYXwWxaBh85hDSuKPfrx7Kr5gqvbgnc3hwfWA=";
+    hash = "sha256-zpSuiZ7GpcVT7fEHZhypXn8wPBUHnY/Ej4u8vYQpoos=";
   };
 
-  cargoHash = "sha256-eeyKsKFb4XyCHph3cT4mTj2d3ymM83N8QHRZYFBnjrk=";
+  cargoHash = "sha256-flbFywLgh+zI6oJytNJaUvR8HFvIIrTkKVovOsUJyaI=";
 
   meta = {
     description = "Open source selfhosted spreadsheet engine";
@@ -49,7 +49,7 @@ let
     buildAndTestSubdir = "webapp/app.ironcalc.com/server";
     cargoRoot = "webapp/app.ironcalc.com/server";
 
-    cargoHash = "sha256-bd1EGOzxpNNdms1F7mEXnC9avn85aVGa3Rcxy+U7+GY=";
+    cargoHash = "sha256-vP76q4LFpM2DJZw8q4V1JjlO45dVTf+StDePemOkaK0=";
 
     strictDeps = true;
     __structuredAttrs = true;
