From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] bitwarden-directory-connector: add updateScript and changelog
Date: Tue, 29 Dec 2026 09:56:34 +0000
Message-ID: <608865.patch.43055252625f@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/43055252625fa31cd44fbf1889dee1f31f206b74
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095634.whdJ_CzVy3K6AY23lvL49in9atz1Rmh-ISOFH_mcCMg@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../by-name/bi/bitwarden-directory-connector/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index 850169d016ac..4b430ec4fe92 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -5,6 +5,7 @@
   electron,
   fetchFromGitHub,
   libsecret,
+  nix-update-script,
   nixosTests,
   nodejs-slim_26,
   pkg-config,
@@ -126,13 +127,17 @@ buildNpmPackage (finalAttrs: {
     rustPlatform.cargoSetupHook
   ];
 
-  passthru.tests = {
-    inherit (nixosTests) bitwarden-directory-connector bitwarden-directory-connector-cli;
+  passthru = {
+    tests = {
+      inherit (nixosTests) bitwarden-directory-connector bitwarden-directory-connector-cli;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     description = "LDAP connector for Bitwarden";
     homepage = "https://github.com/bitwarden/directory-connector";
+    changelog = "https://github.com/bitwarden/directory-connector/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       Silver-Golden
