From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radicle-node: 1.10.3 -> 1.11.0
Date: Wed, 23 Dec 2026 23:35:40 +0000
Message-ID: <606702.patch.f2458d797fac@nixpkgs.nixlore.dev>
In-Reply-To: <606702@nixpkgs.nixlore.dev>
References: <606702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606702/commits/f2458d797fac12d0cc195de4fb83573062c378eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/CHANGELOG.md
(cherry picked from commit 720e95a41510d89edc776aeaeba922ec9d12b304)
---
 nixos/modules/services/misc/radicle.nix  |  2 ++
 pkgs/by-name/ra/radicle-node/package.nix | 15 +++++++++------
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index c8728e75c056..a776b0eac973 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -319,6 +319,8 @@ in
                 # Needed by git upload-pack which calls alarm() and setitimer() when providing a rad clone
                 "@timer"
               ];
+              # required by openssh version check
+              BindReadOnlyPaths = [ "/etc/passwd" ];
             };
             confinement.packages = [ cfg.package ];
           }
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
 
