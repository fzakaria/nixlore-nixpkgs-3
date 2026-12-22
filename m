From: "Cheng Xu" <git@xuc.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-zigbuild: 0.23.4 -> 0.25.0
Date: Tue, 22 Dec 2026 21:34:50 +0000
Message-ID: <606157.patch.e34346304d22@nixpkgs.nixlore.dev>
In-Reply-To: <606157@nixpkgs.nixlore.dev>
References: <606157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606157/commits/e34346304d22a506c576b251c7212e99ba33f313
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9beb8a2ab432e0a62fbeed2c41fa764106d252e0)
---
 pkgs/by-name/ca/cargo-zigbuild/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-zigbuild/package.nix b/pkgs/by-name/ca/cargo-zigbuild/package.nix
index 4b590293e41b..11bd7682b537 100644
--- a/pkgs/by-name/ca/cargo-zigbuild/package.nix
+++ b/pkgs/by-name/ca/cargo-zigbuild/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-zigbuild";
-  version = "0.23.4";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "rust-cross";
     repo = "cargo-zigbuild";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vJLRjqcakU8E2aL3SAyi0twLZ765BYS/nVKDKYQ6eWo=";
+    hash = "sha256-cD7Iik4mgZyFG8Q2pj2ZGEqNlyx2DiohEd4+nwqLJxs=";
   };
 
-  cargoHash = "sha256-ARFcXDd2uv8e7rO01wfWONOFT3eN2SCGd1g727tgn8s=";
+  cargoHash = "sha256-Dm02OyrNEfmCMtcHSvhZEWSFi1pMtkgncaB31S27xQA=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -28,6 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix PATH : ${zig}/bin
   '';
 
+  nativeCheckInputs = [ zig ];
+  preCheck = ''
+    export CARGO_ZIGBUILD_CACHE_DIR="$TMPDIR/cargo-zigbuild-cache"
+    export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/zig-cache"
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
