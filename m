From: "Hugo Renard" <hugo.renard@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listmonk: 6.2.0 -> 7.0.0-beta.3
Date: Thu, 19 Nov 2026 19:49:42 +0000
Message-ID: <590571.patch.967dacfeb0c3@nixpkgs.nixlore.dev>
In-Reply-To: <590571@nixpkgs.nixlore.dev>
References: <590571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590571/commits/967dacfeb0c369446ef065b8529a6a9be3310cc7
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/listmonk.nix                   |  1 +
 pkgs/by-name/li/listmonk/email-builder.nix | 37 ---------
 pkgs/by-name/li/listmonk/frontend.nix      | 36 ---------
 pkgs/by-name/li/listmonk/package.nix       | 93 +++++++++++++++++++---
 4 files changed, 83 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/by-name/li/listmonk/email-builder.nix
 delete mode 100644 pkgs/by-name/li/listmonk/frontend.nix

diff --git a/nixos/tests/listmonk.nix b/nixos/tests/listmonk.nix
index 7a43d09b7c22..6aac66d0bd8b 100644
--- a/nixos/tests/listmonk.nix
+++ b/nixos/tests/listmonk.nix
@@ -8,6 +8,7 @@ import ./make-test-python.nix (
       { pkgs, ... }:
       {
         services.mailhog.enable = true;
+        services.mailhog.setSendmail = false;
         services.listmonk = {
           enable = true;
           database = {
diff --git a/pkgs/by-name/li/listmonk/email-builder.nix b/pkgs/by-name/li/listmonk/email-builder.nix
deleted file mode 100644
index 4b069365903e..000000000000
--- a/pkgs/by-name/li/listmonk/email-builder.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  stdenv,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
-  nodejs,
-  src,
-  version,
-  meta,
-}:
-
-stdenv.mkDerivation {
-  pname = "listmonk-email-builder";
-  inherit version;
-
-  src = "${src}/frontend/email-builder";
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${src}/frontend/email-builder/yarn.lock";
-    hash = "sha256-ANPLOL9j0gljtNtbfb+ZifVRN9vLexPddAevpeFwX4o=";
-  };
-
-  nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
-    nodejs
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    cp -R dist/* $out
-    runHook postInstall
-  '';
-
-  inherit meta;
-}
diff --git a/pkgs/by-name/li/listmonk/frontend.nix b/pkgs/by-name/li/listmonk/frontend.nix
deleted file mode 100644
index cb82721de315..000000000000
--- a/pkgs/by-name/li/listmonk/frontend.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenv,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
-  nodejs,
-  meta,
-  version,
-  src,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "listmonk-frontend";
-  inherit version;
-
-  src = "${src}/frontend";
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${src}/frontend/yarn.lock";
-    hash = "sha256-R2xHcHksTtFfFh41FLeBhpuz84ceixGt6oz6SQWWyMQ=";
-  };
-
-  nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
-    nodejs
-  ];
-
-  installPhase = ''
-    mkdir -p $out/admin
-    cp -R dist/* $out/admin
-    cp node_modules/altcha/dist/altcha.umd.cjs $out/altcha.umd.js
-  '';
-
-  inherit meta;
-})
diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
index b1892a6615a6..e0271aa3c8f2 100644
--- a/pkgs/by-name/li/listmonk/package.nix
+++ b/pkgs/by-name/li/listmonk/package.nix
@@ -7,23 +7,81 @@
   stuffbin,
   nixosTests,
   nix-update-script,
+  bun,
+  vitejs,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "listmonk";
-  version = "6.2.0";
+  version = "7.0.0-beta.3";
 
   src = fetchFromGitHub {
     owner = "knadh";
     repo = "listmonk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yLOs1vhTV/0zzq/2Rk5rJ3/1z+kE5xaYODM5NO06F6U=";
+    hash = "sha256-fz79tiHq94PgTMF2w0UimxPyET0pylDQr4Y8khkL+O4=";
   };
 
-  vendorHash = "sha256-t4l8872bniTmNIW4ias1gImURJgrR6htXkncqfrJ+AU=";
+  vendorHash = "sha256-FfoW9xjHSG2hGmg8QuCnDhWJh/xPiOoR3OVRXIAXYR0=";
+
+  node_modules = stdenv.mkDerivation {
+    pname = "${finalAttrs.pname}-node_modules";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/static/admin";
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+      bun install \
+        --cpu="*" \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --os="*"
+
+      pushd assets/js/email-builder
+      bun install \
+        --cpu="*" \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --os="*"
+      popd
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/assets/js/email-builder
+      cp -R node_modules $out
+      cp -R assets/js/email-builder/node_modules $out/assets/js/email-builder/
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+
+    outputHash = "sha256-vP9+0fR2/8qW0kPBKqmDT1RiUQUam6mauXwD/+fJW0g=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
 
   nativeBuildInputs = [
     stuffbin
+    bun
+    vitejs
   ];
 
   ldflags = [
@@ -33,6 +91,19 @@ buildGoModule (finalAttrs: {
     "-X \"main.buildString=v${finalAttrs.version} (${stdenv.hostPlatform.system})\""
   ];
 
+  postConfigure = ''
+    cp -R ${finalAttrs.node_modules}/. static/admin/
+  '';
+
+  postBuild = ''
+    pushd static/admin
+    pushd assets/js/email-builder
+    vite build
+    popd
+    bun ./build.mjs
+    popd
+  '';
+
   postInstall = ''
     mv $out/bin/cmd $out/bin/listmonk
   '';
@@ -46,10 +117,11 @@ buildGoModule (finalAttrs: {
         "queries"
         "permissions.json"
         "static/public:/public"
-        "${finalAttrs.passthru.frontend}/altcha.umd.js:/public/static/altcha.umd.js"
+        "static/admin/views:/admin/views"
+        "static/admin/partials:/admin/partials "
+        "static/admin/dist:/admin/static"
+        "static/admin/i18n.txt:/admin/i18n.txt"
         "static/email-templates"
-        "${finalAttrs.passthru.frontend}/admin:/admin"
-        "${finalAttrs.passthru.email-builder}:/admin/static/email-builder"
         "i18n:/i18n"
       ];
     in
@@ -58,16 +130,15 @@ buildGoModule (finalAttrs: {
         ${lib.concatStringsSep " " vfsMappings}
     '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
-    frontend = callPackage ./frontend.nix { inherit (finalAttrs) meta version src; };
-    email-builder = callPackage ./email-builder.nix { inherit (finalAttrs) meta version src; };
     tests = { inherit (nixosTests) listmonk; };
     updateScript = nix-update-script {
       extraArgs = [
         "-s"
-        "frontend"
-        "-s"
-        "email-builder"
+        "node_modules"
       ];
     };
   };
