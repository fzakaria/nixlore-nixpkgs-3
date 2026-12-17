From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauthy: 0.38.3 -> 0.38.4 https://github.com/sebadob/rauthy/releases/tag/v0.38.4 also fix the changed i18n setup
Date: Thu, 17 Dec 2026 21:35:28 +0000
Message-ID: <603945.patch.4ce173b081a4@nixpkgs.nixlore.dev>
In-Reply-To: <603945@nixpkgs.nixlore.dev>
References: <603945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603945/commits/4ce173b081a4450d22841e88e27e879a3fa1b161
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rauthy/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 2a93fabce4a0..d447ba6ffaeb 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -19,13 +19,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rauthy";
-  version = "0.38.3";
+  version = "0.38.4";
 
   src = fetchFromGitHub {
     owner = "sebadob";
     repo = "rauthy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xjFe4P1YY2s87a65d44AQCTcLSBSjVeOxtgon8TCFuk=";
+    hash = "sha256-CgBmIIOvvd8ZU6MfTjGvGWkfU1W8NM0g9Qy3I7/jx50=";
   };
 
   nativeBuildInputs = [
@@ -49,10 +49,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/frontend";
-    hash = "sha256-IjYGvzo1XEQMxmxXPi8mzrDZw/oedNMgn+S19yiMPww=";
+    hash = "sha256-h6L+BXmGyaeQrUvcZLHo0ovDhFGI8qkmhmgVrX1xHmI=";
   };
 
-  cargoHash = "sha256-IlBdiLy8D4Y61Q4SHP6NwnaP21EP2msQ3m1unHUz3qI=";
+  cargoHash = "sha256-oxW7nID5zglCJqqur2oBnQ63uLciM9MHClf5x6zAOig=";
+  cargoBuildFlags = [ "--package=rauthy" ];
 
   # Fetch the FIDO MDS blob from archive.org as it's otherwise unversioned and heavily ratelimited.
   fidoMdsBlob = fetchurl {
@@ -61,6 +62,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   preBuild = ''
+    # Generate the translation bundles before building the frontend and server.
+    cargo run --offline --locked -p rauthy-i18n-prep --features rauthy-i18n/__i18n-prep
+
     pushd src/wasm-modules
     wasm-pack build -d ../../frontend/src/wasm/spow --no-pack --out-name spow --features spow
     wasm-pack build -d ../../frontend/src/wasm/md --no-pack --out-name md --features md
