From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] bitwarden-directory-connector: remove unused dependencies and workarounds
Date: Tue, 29 Dec 2026 22:17:27 +0000
Message-ID: <609169.patch.a378fed658f9@nixpkgs.nixlore.dev>
In-Reply-To: <609169@nixpkgs.nixlore.dev>
References: <609169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609169/commits/a378fed658f913f0bc39f278674035f463a44284
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../bi/bitwarden-directory-connector/package.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index 548e09b3a36d..23f1440f73a9 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -4,12 +4,9 @@
   cargo,
   electron,
   fetchFromGitHub,
-  libsecret,
   nix-update-script,
   nixosTests,
   nodejs-slim_26,
-  pkg-config,
-  python3,
   rustc,
   rustPlatform,
   versionCheckHook,
@@ -57,16 +54,9 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-1YcdUuAAIFevZJg4dY9xEBw0TLsUFoMGoMW7ZPKbqjQ=";
   };
 
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-  makeCacheWritable = true;
   npmFlags = [ "--engine-strict" ];
   npmBuildScript = if cli then "build:cli:prod" else "build:dist";
 
-  preBuild = ''
-    ln -s ../node_modules native/node_modules
-  '';
-
   postBuild = lib.optionalString cli ''
     npm run build:native:release
     npm run copy:native:build-cli
@@ -117,15 +107,9 @@ buildNpmPackage (finalAttrs: {
   ];
   versionCheckKeepEnvironment = [ "HOME" ];
 
-  buildInputs = [
-    libsecret
-  ];
-
   nativeBuildInputs = [
     cargo
     finalAttrs.nodejs.npm
-    (python3.withPackages (ps: with ps; [ setuptools ]))
-    pkg-config
     rustc
     rustPlatform.cargoSetupHook
   ];
