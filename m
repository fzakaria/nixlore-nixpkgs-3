From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazypeon: 0.1.1 -> 0.1.4
Date: Tue, 29 Dec 2026 13:41:00 +0000
Message-ID: <608932.patch.d272f6739faa@nixpkgs.nixlore.dev>
In-Reply-To: <608932@nixpkgs.nixlore.dev>
References: <608932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608932/commits/d272f6739faa2eefc2ebcfa359d2d9f28faf8af8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Faugus/lazypeon/releases/tag/v0.1.4
Diff: https://github.com/Faugus/lazypeon/compare/v0.1.1...v0.1.4
---
 pkgs/by-name/la/lazypeon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazypeon/package.nix b/pkgs/by-name/la/lazypeon/package.nix
index 91e78b9ac852..ee61921d43c3 100644
--- a/pkgs/by-name/la/lazypeon/package.nix
+++ b/pkgs/by-name/la/lazypeon/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lazypeon";
-  version = "0.1.1";
+  version = "0.1.4";
 
   __structuredAttrs = true;
 
@@ -19,13 +19,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Faugus";
     repo = "lazypeon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gD89ehdS1Kij5o4cRSBKb4zC5lRNGKwkd53ztfhMtpI=";
+    hash = "sha256-iiPnfYUg2SaIwRH/wSTbIkgmem1hIsv2NiBjkayX+3Q=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ aws-lc ];
 
-  cargoHash = "sha256-p15S9jaiXUjkD+6rjcdF5uc7tFh3d9As9bubQ773sfA=";
+  cargoHash = "sha256-J12prw666n/qg7rlTKipr1W5VlhHn4vqmCScw4Sq0qU=";
 
   postInstall = ''
     install -Dm644 ${lib.getExe finalAttrs.passthru.gamelogin} -t $out/libexec/openbnet
