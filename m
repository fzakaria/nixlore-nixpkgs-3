From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironcalc: 0.9.1 -> 0.10.0
Date: Thu, 31 Dec 2026 13:28:32 +0000
Message-ID: <609803.c8255290404@nixpkgs.nixlore.dev>
In-Reply-To: <609803@nixpkgs.nixlore.dev>
References: <609803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609803#issuecomment-8255290404
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609803](https://github.com/NixOS/nixpkgs/pull/609803)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52965738836/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 6ee93eda4c7f129830b950c3c15b6af6cc5c9c31 → 6ee93eda4c7f129830b950c3c15b6af6cc5c9c31\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 6ee93eda4c7f129830b950c3c15b6af6cc5c9c31 --head 6ee93eda4c7f129830b950c3c15b6af6cc5c9c31 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/ir/ironcalc/frontend/frontend.nix b/pkgs/by-name/ir/ironcalc/frontend/frontend.nix
index 51daf418c64552c977f4112cc848533f3d394c58..982e8afc95d7cbb384b73575c9d567a2fbc14ff2 100644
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
index 6da5a68b7bff5065e7374dc86ea188123b98ad80..705fe15fe80064de3d9a7d9499b35845d5397575 100644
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
index f337b9a9cf11bcaba44e0a882b3a838d5aded692..901650a8720d9cd099eae6e83e4a5649841bc676 100644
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
index d9f5a34ac769916c7eec4dfddb1d36b580bc15c0..15cb170e322881908cdad7f8c593df7dfba8d5ed 100644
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
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 12 packages (10 unique)
- `ironcalc.tests.frontend`
- `ironcalc.tests.nodejs`
- `ironcalc.tests.python` = `python314Packages.ironcalc`
- `ironcalc.tests.server`
- `ironcalc.tests.tools`
- `ironcalc.tests.wasm`
- `ironcalc.tests.widget` = `ironcalc.tests.workbook`
- `ironcalc.tests.wrapper`
- `ironcalc`
- `python315Packages.ironcalc`

---

---
### `x86_64-linux`

✅ → ✅ · 12 packages (10 unique)
- `ironcalc.tests.frontend`
- `ironcalc.tests.nodejs`
- `ironcalc.tests.python` = `python314Packages.ironcalc`
- `ironcalc.tests.server`
- `ironcalc.tests.tools`
- `ironcalc.tests.wasm`
- `ironcalc.tests.widget` = `ironcalc.tests.workbook`
- `ironcalc.tests.wrapper`
- `ironcalc`
- `python315Packages.ironcalc`
