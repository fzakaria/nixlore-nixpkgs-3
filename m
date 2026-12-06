From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] renovate: use versionCheckHook
Date: Sun, 06 Dec 2026 11:24:29 +0000
Message-ID: <598285.patch.0028b1d75821@nixpkgs.nixlore.dev>
In-Reply-To: <598285@nixpkgs.nixlore.dev>
References: <598285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598285/commits/0028b1d75821179705afced51ad85076f967e8a3
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206112429.EWHxeDuaE2Didv1sPSe8enpVntUe55XGQ7E5iivfEr8@z>

---
 pkgs/by-name/re/renovate/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 8b401438790f..0e67f69d7421 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -14,6 +14,7 @@
   nix-update-script,
   yq-go,
   cctools,
+  versionCheckHook,
 }:
 
 let
@@ -52,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     cctools # contains libtool, required by better-sqlite3
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
@@ -103,7 +107,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      version = testers.testVersion { package = finalAttrs.finalPackage; };
       vm-test = nixosTests.renovate;
     };
     updateScript = nix-update-script {
