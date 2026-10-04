From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/88] silverbullet: 2.12.1 -> 3.0.1
Date: Sun, 04 Oct 2026 18:43:50 +0000
Message-ID: <570239.patch.b19d234a25e4@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/b19d234a25e43f605997a28da6bc6a18dca02ff0
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silverbullet/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index 46f9470a6bee..6d4a9dadedbb 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "silverbullet";
-  version = "2.12.1";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "silverbulletmd";
     repo = "silverbullet";
     rev = finalAttrs.version;
-    hash = "sha256-tXzfqelNwlG3iVIkhVDmXjDR6iKaUbVH5NQicDyHsDQ=";
+    hash = "sha256-G4jyojhfiojfhxUdfjIqQtO6VsBHOv+IDSfSrS57h2w=";
   };
 
-  cargoHash = "sha256-v0CJqq3Rz2dMyl8mA1hj1brnvbRc8rVo8UhOIQnNWFo=";
+  cargoHash = "sha256-gHQ6H0JFbryijqGSC3X0yMlSECPbbY6qQBFFpK7KXPk=";
 
   cargoBuildFlags = [
     "-p"
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pname = "silverbullet-frontend";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-1bzN7tsERaRUc9J3Yr23mj6kP/eZ9pW771ODUEW75lo=";
+    npmDepsHash = "sha256-i/aMciCXgSTYEzKwz4iGQ4Y0SjINFuiFvqldm19tUik=";
 
     patches = [
       (replaceVars ./override-version.patch { inherit (finalAttrs) version; })
@@ -53,6 +53,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp ${finalAttrs.frontend}/version.json .
   '';
 
+  checkFlags = [
+    # these tests seem to fail because it either needs SB desktop or it needs
+    # some kind of networking that breaks in the sandbox.
+    "--skip=writes::desktop_folder_space_reload_waits_for_the_runtime_then_reports_no_runtime"
+    "--skip=migration_boot"
+    "--skip=spaces_json_with_legacy_settings_boots_and_warns"
+    "--skip=serves_pages_anonymously"
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
   doInstallCheck = true;
