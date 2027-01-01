From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slidev-cli: 53.2.1 -> 54.0.0
Date: Fri, 01 Jan 2027 00:23:05 +0000
Message-ID: <609990.patch.0ad0feb51802@nixpkgs.nixlore.dev>
In-Reply-To: <609990@nixpkgs.nixlore.dev>
References: <609990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609990/commits/0ad0feb51802de122b50d0bde05def122876de88
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slidev-cli/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slidev-cli/package.nix b/pkgs/by-name/sl/slidev-cli/package.nix
index 96def6ea4014..7b22f6f75c8b 100644
--- a/pkgs/by-name/sl/slidev-cli/package.nix
+++ b/pkgs/by-name/sl/slidev-cli/package.nix
@@ -6,6 +6,7 @@
   pnpm_12,
   nodejs-slim,
   pnpmConfigHook,
+  versionCheckHook,
   nix-update-script,
 }:
 let
@@ -13,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "slidev-cli";
-  version = "53.2.1";
+  version = "54.0.0";
 
   src = fetchFromGitHub {
     owner = "slidevjs";
     repo = "slidev";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iEw9zi1X2kWcIpwf0CkjAEhoQHGDuISYw+h6bEAqdw0=";
+    hash = "sha256-NdBDDtx/h1OLIyEFRM5NnCwHaUkNTLQ35rkmVXbvHN0=";
   };
 
   postPatch = ''
@@ -40,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-F3VTLmo0fQDWEcvaGdeRamuIUkHauGY/wW7RZ9OAkZE=";
+    hash = "sha256-wRYqO0yCUnwdtrAIIZAu4wxwie6CbbgC/3a4ERWAvEc=";
   };
 
   nativeBuildInputs = [
@@ -82,6 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
