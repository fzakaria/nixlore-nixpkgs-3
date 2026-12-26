From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] packsquash: fix build with rust 1.100
Date: Sat, 26 Dec 2026 20:32:25 +0000
Message-ID: <607759.patch.267e8d422518@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/267e8d4225180b4ca7d5fbac586a142100b3d114
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/pa/packsquash/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/packsquash/package.nix b/pkgs/by-name/pa/packsquash/package.nix
index 9915b296aab4..3de664682b08 100644
--- a/pkgs/by-name/pa/packsquash/package.nix
+++ b/pkgs/by-name/pa/packsquash/package.nix
@@ -20,6 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-dx2Cm2zNr9FARd1fc6ehynxrA1qHwtQQGMmEbGuc0dk=";
 
+  # Fix build with rust ≥1.100: https://github.com/RustAudio/dasp/pull/204
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/*/dasp_signal-*/src/ops.rs \
+      --replace-fail 'core::intrinsics::sinf64(x)' 'core::intrinsics::sin(x)'
+  '';
+
   env = {
     # Requires nightly toolchain for feature(core_intrinsics)
     RUSTC_BOOTSTRAP = 1;
