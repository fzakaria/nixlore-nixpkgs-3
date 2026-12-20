From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurelia: 0.6.2 -> 0.7.0
Date: Sun, 20 Dec 2026 20:48:01 +0000
Message-ID: <605203.patch.6ad3b41910d5@nixpkgs.nixlore.dev>
In-Reply-To: <605203@nixpkgs.nixlore.dev>
References: <605203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605203/commits/6ad3b41910d54556fe05c4339e9771f664258885
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Drackrath/Aurelia/releases/tag/v0.7.0
Diff: https://github.com/Drackrath/Aurelia/compare/v0.6.2...v0.7.0
---
 pkgs/by-name/au/aurelia/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/aurelia/package.nix b/pkgs/by-name/au/aurelia/package.nix
index baf2529ace43..180b87153723 100644
--- a/pkgs/by-name/au/aurelia/package.nix
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -11,11 +11,12 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
   xz,
+  zstd,
 }:
 
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aurelia";
-  version = "0.6.2";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -23,7 +24,7 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Drackrath";
     repo = "Aurelia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6wPrjWVeQpSqXxnKg7ORz8cmYnY0WKWmbGsCtg7kYOs=";
+    hash = "sha256-eF0w53mYvQDsOzkVuRDMSuHQrfGnhO8NMXIjeHrKr7A=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -32,9 +33,10 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
     dbus
     xz
+    zstd
   ];
 
-  cargoHash = "sha256-LDGj+1sIaXA6IKyiVKiuyFzzMcqb2lOM6K5sdqnYBxs=";
+  cargoHash = "sha256-t0mANq9kzGlP2PFIdIyBWvl02pu7SbBEMKpNrjPhTCA=";
 
   nativeCheckInputs = [
     cacert
