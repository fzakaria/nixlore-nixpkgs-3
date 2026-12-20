From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yopass: 16.2.0 -> 17.1.0
Date: Sun, 20 Dec 2026 21:36:15 +0000
Message-ID: <605229.patch.688c4e2bd142@nixpkgs.nixlore.dev>
In-Reply-To: <605229@nixpkgs.nixlore.dev>
References: <605229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605229/commits/688c4e2bd142af34c82ad94c1dd933b5e8b30f6f
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has deprecated and removed the Golang based server, now both
CLI and the Server are in Rust.
- https://github.com/jhaals/yopass/releases/tag/17.1.0

Other changes since 16.2.0
- https://github.com/jhaals/yopass/releases/tag/16.3.0
- https://github.com/jhaals/yopass/releases/tag/17.0.0

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/yo/yopass/cli.nix     | 28 +++++++++++++++++
 pkgs/by-name/yo/yopass/package.nix | 48 +++++++++++++++++-------------
 pkgs/by-name/yo/yopass/website.nix |  6 +++-
 3 files changed, 61 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/yo/yopass/cli.nix

diff --git a/pkgs/by-name/yo/yopass/cli.nix b/pkgs/by-name/yo/yopass/cli.nix
new file mode 100644
index 000000000000..fe291aae295c
--- /dev/null
+++ b/pkgs/by-name/yo/yopass/cli.nix
@@ -0,0 +1,28 @@
+{
+  aws-lc,
+  pkg-config,
+  rustPlatform,
+  src,
+  version,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "yopass-cli";
+  inherit version src;
+
+  __structuredAttrs = true;
+
+  cargoRoot = "cli";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-FijGb6mF1a0mitkQHpAO8iZ6jictCrX1TzQE/CLkPN0=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
+  cargoTestFlags = [
+    "--bin"
+    "yopass"
+  ];
+})
diff --git a/pkgs/by-name/yo/yopass/package.nix b/pkgs/by-name/yo/yopass/package.nix
index 24b530c670ce..1d254f50f1ee 100644
--- a/pkgs/by-name/yo/yopass/package.nix
+++ b/pkgs/by-name/yo/yopass/package.nix
@@ -1,52 +1,60 @@
 {
-  buildGoLatestModule,
+  aws-lc,
+  cacert,
   callPackage,
   fetchFromGitHub,
-  makeBinaryWrapper,
   lib,
+  makeBinaryWrapper,
   nixosTests,
+  pkg-config,
+  rustPlatform,
 }:
 let
-  version = "16.2.0";
+  version = "17.1.0";
   src = fetchFromGitHub {
     owner = "jhaals";
     repo = "yopass";
     tag = version;
-    hash = "sha256-gdX3jhaOi+DwA2sI7jB19a+NBtRAjC7uDvAb5Li/aNI=";
+    hash = "sha256-V6nznTZbiBJJVg1cN01unafmklzsRixWyZsIzylpWZQ=";
   };
 
+  cli = callPackage ./cli.nix { inherit src version; };
   website = callPackage ./website.nix { inherit src version; };
 in
-buildGoLatestModule (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   inherit version src;
   pname = "yopass";
 
   __structuredAttrs = true;
 
-  # go.work only adds deploy/cdk (AWS Lambda deployment); go mod vendor
-  # refuses to run in workspace mode.
-  env.GOWORK = "off";
+  cargoRoot = "server";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  vendorHash = "sha256-7cN47LWlGHSAnhK31O3V9ryetcWczG/fyUVANdhG5VY=";
+  cargoHash = "sha256-EvNRcfhjea8KPXlxYX526OOr6HM001INcNqia7HzGYE=";
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  subPackages = [
-    "cmd/yopass"
-    "cmd/yopass-server"
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
   ];
 
-  checkFlags = [
-    # Disable tests that require network access
-    "-skip=TestSecretNotFoundError"
-  ];
+  buildInputs = [ aws-lc ];
+
+  checkType = "debug";
+
+  nativeCheckInputs = [ cacert ];
+
+  env.YOPASS_VERSION = finalAttrs.version;
 
   postInstall = ''
+    ln -s ${cli}/bin/yopass $out/bin/yopass
     wrapProgram $out/bin/yopass-server \
-      --add-flags "--asset-path ${website}"
+      --set-default ASSET_PATH ${website}
   '';
 
-  passthru.tests = nixosTests.yopass;
+  passthru = {
+    inherit cli website;
+    tests = nixosTests.yopass;
+  };
 
   meta = {
     description = "Secure sharing of secrets, passwords and files";
diff --git a/pkgs/by-name/yo/yopass/website.nix b/pkgs/by-name/yo/yopass/website.nix
index 60b1e08c3890..9f399b136f7e 100644
--- a/pkgs/by-name/yo/yopass/website.nix
+++ b/pkgs/by-name/yo/yopass/website.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-vUcCKdySGoHqf5khSUGP/jN0YPmPwRg9EOJa77dk1L0=";
+    hash = "sha256-AMvNGXOGA6yJ7XfbdLiQzNWNx+kLY+hObFmZDSIwbfE=";
   };
 
   nativeBuildInputs = [
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs-slim
   ];
 
+  postBuild = ''
+    find dist/assets -type f \( -name '*.js' -o -name '*.css' \) -exec gzip -9kn {} +
+  '';
+
   installPhase = ''
     runHook preInstall
 
