From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radicle-node: 1.10.3 -> 1.11.0
Date: Wed, 23 Dec 2026 19:02:27 +0000
Message-ID: <606577.patch.62e4b1c5b113@nixpkgs.nixlore.dev>
In-Reply-To: <606577@nixpkgs.nixlore.dev>
References: <606577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606577/commits/62e4b1c5b11349a7a3eaec45ce9432c01efc9b77
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/CHANGELOG.md
---
 pkgs/by-name/ra/radicle-node/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index 6a0799294cd6..39847db5e609 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -7,7 +7,7 @@
   lib,
   makeBinaryWrapper,
   pkg-config,
-  libgit2,
+  libgit2_2,
   man-db,
   nixosTests,
   openssh,
@@ -18,9 +18,9 @@
   versionCheckHook,
   nix-update-script,
 
-  version ? "1.10.3",
-  srcHash ? "sha256-xbVu+s4TQMc6fA8iUNq01y5lDxfC76Pwe6Z2rqA6C5Q=",
-  cargoHash ? "sha256-zQ6XnDJt3pek0WzC0J8PY111LGuzZeSCZ1QxwYAhPWw=",
+  version ? "1.11.0",
+  srcHash ? "sha256-HhhCCUqmgrqnEyHB9JNr4tJsMTaTTVIYuLWLrNl1n0Q=",
+  cargoHash ? "sha256-GepbFRGdaIR9YQjJzq0Toguds0VVu0MUTZ0H7V1oPak=",
   updateScriptExtraArgs ? [ ],
   updateScript ? nix-update-script { extraArgs = updateScriptExtraArgs; },
 }:
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ libgit2 ];
+  buildInputs = [ libgit2_2 ];
 
   preBuild = ''
     export GIT_HEAD=$(<$src/.git_head)
@@ -67,7 +67,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=radicle-remote-helper"
   ];
 
-  nativeCheckInputs = [ gitMinimal ];
+  nativeCheckInputs = [
+    gitMinimal
+    openssh
+  ];
 
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
