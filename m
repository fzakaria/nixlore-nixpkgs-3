From: "nwevlt" <envie.rose@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-tweaks: 0.2.2 -> 0.2.7
Date: Sun, 27 Dec 2026 14:04:06 +0000
Message-ID: <608065.patch.196c53f88637@nixpkgs.nixlore.dev>
In-Reply-To: <608065@nixpkgs.nixlore.dev>
References: <608065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608065/commits/196c53f8863765f13ae5b0851e9b9b78e3fdba8b
X-GitHub-Login: nwevlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cosmic-ext-tweaks: 0.2.2 -> 0.2.7
Added aws-lc to buildinputs as it is needed during the compiling
process. Changed source repo location from cosmic-utils to
cosmic-ext-orbit.

Signed-off-by: nwevlt <envie.rose@tutamail.com>
---
 pkgs/by-name/co/cosmic-ext-tweaks/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-tweaks/package.nix b/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
index 9252a6b60566..0b922a15f22c 100644
--- a/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
@@ -9,21 +9,22 @@
   fetchFromGitHub,
   libcosmicAppHook,
   just,
+  aws-lc,
   openssl,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-ext-tweaks";
-  version = "0.2.2";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ext-tweaks";
     tag = finalAttrs.version;
-    hash = "sha256-kREYDT42Xh/APrZAs3uho6Mw2MNEGeG0jc00I2yQemI=";
+    hash = "sha256-YPXrPNAjkH0q/NeelUPPq+mc7bv63RCXfM5AYYUks64=";
   };
 
-  cargoHash = "sha256-mC19GLLHrjqYXl052HoNFscz9zzQWVBBm0OxzXoUd8U=";
+  cargoHash = "sha256-klGWxH4bKjFOwYVr15+aWHdw575dPwOObVTJUx725Es=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
@@ -35,7 +36,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     just
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    aws-lc
+  ];
 
   dontUseJustBuild = true;
   dontUseJustCheck = true;
@@ -52,9 +56,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/cosmic-ext-tweaks/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-ext-orbit/cosmic-ext-tweaks/releases/tag/${finalAttrs.version}";
     description = "Tweaking tool for the COSMIC Desktop Environment";
-    homepage = "https://github.com/cosmic-utils/cosmic-ext-tweaks";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-tweaks";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-tweaks";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
