From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] bitwarden-directory-connector-cli: fix missing native module
Date: Tue, 29 Dec 2026 09:56:28 +0000
Message-ID: <608865.patch.133af707baa2@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/133af707baa24d9ab7da523b3d1b03d0f7f2da39
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095628.5MtNRVq-aa1nps8vZ3OhRstbBvANVlvjYYdVkahFJg4@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../bitwarden-directory-connector/default.nix | 28 +++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
index 372e913afb8c..feced1dcf0de 100644
--- a/pkgs/tools/security/bitwarden-directory-connector/default.nix
+++ b/pkgs/tools/security/bitwarden-directory-connector/default.nix
@@ -10,6 +10,8 @@
   python3,
   rustc,
   rustPlatform,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -18,6 +20,8 @@ let
       name,
       npmBuildScript,
       installPhase,
+      postBuild ? "",
+      doInstallCheck ? false,
     }:
     buildNpmPackage (finalAttrs: {
       pname = name;
@@ -64,12 +68,23 @@ let
       env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
       makeCacheWritable = true;
-      inherit npmBuildScript installPhase;
+      inherit
+        npmBuildScript
+        postBuild
+        installPhase
+        doInstallCheck
+        ;
 
       preBuild = ''
         ln -s ../node_modules native/node_modules
       '';
 
+      nativeInstallCheckInputs = [
+        versionCheckHook
+        writableTmpDirAsHomeHook
+      ];
+      versionCheckKeepEnvironment = [ "HOME" ];
+
       buildInputs = [
         libsecret
       ];
@@ -128,16 +143,19 @@ in
   bitwarden-directory-connector-cli = common {
     name = "bitwarden-directory-connector-cli";
     npmBuildScript = "build:cli:prod";
+    postBuild = ''
+      npm run build:native:release
+      npm run copy:native:build-cli
+    '';
+    doInstallCheck = true;
     installPhase = ''
       runHook preInstall
 
       mkdir -p $out/libexec/bitwarden-directory-connector
       cp -R build-cli $out/libexec/bitwarden-directory-connector
 
-      # needs to be wrapped with nodejs so that it can be executed
-      chmod +x $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js
-      mkdir -p $out/bin
-      ln -s $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js $out/bin/bitwarden-directory-connector-cli
+      makeWrapper ${lib.getExe nodejs-slim_24} $out/bin/bitwarden-directory-connector-cli \
+        --add-flags $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js
 
       runHook postInstall
     '';
