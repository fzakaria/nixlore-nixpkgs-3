From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] drill: 0.9.0 -> 0.9.1
Date: Thu, 17 Dec 2026 21:49:23 +0000
Message-ID: <603957.patch.90a120ca2c80@nixpkgs.nixlore.dev>
In-Reply-To: <603957@nixpkgs.nixlore.dev>
References: <603957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603957/commits/90a120ca2c80e1f2157b5071e81da1d363004910
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/dr/drill/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dr/drill/package.nix b/pkgs/by-name/dr/drill/package.nix
index 2d06e6cf7905..5607bf663c7f 100644
--- a/pkgs/by-name/dr/drill/package.nix
+++ b/pkgs/by-name/dr/drill/package.nix
@@ -5,20 +5,22 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "drill";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "fcsonline";
     repo = "drill";
-    rev = finalAttrs.version;
-    sha256 = "sha256-jBnRVTnrSfEpN7xgMrlAsCwl62kZpHMI4IeT0rPb+zg=";
+    tag = finalAttrs.version;
+    hash = "sha256-YnInBTqqzbZmFpuw7oyowl9/4BsxFo+/Wd3dVmuPw7A=";
   };
 
-  cargoHash = "sha256-CfPmTmtCpBgxDH043yIedZk9dngPb5L6z7jQpmvtiEA=";
+  cargoHash = "sha256-Wxn1A5i1rDQXc8+yxfE7nO3cCT/Re/IGW8UQFsFvbEg=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
@@ -33,9 +35,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  checkFlags = [
+    # reqwest: No CA certificates were loaded from the system (sandbox)
+    "--skip=actions::request::tests::large_body_without_assign_is_drained_not_retained"
+    "--skip=actions::request::tests::measures_full_body_transfer_time"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "HTTP load testing application inspired by Ansible syntax";
     homepage = "https://github.com/fcsonline/drill";
+    changelog = "https://github.com/fcsonline/drill/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     mainProgram = "drill";
   };
