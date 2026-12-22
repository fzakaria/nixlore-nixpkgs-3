From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] petsc: 3.25.5 -> 3.26.2
Date: Tue, 22 Dec 2026 14:24:13 +0000
Message-ID: <605994.patch.7eb108393107@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/7eb10839310760c758bd43b9f174b84f1afda23a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142413.oqXhLBTJcWXtGYILGewSsTUOg6GoNFmO-kocpMBEaD8@z>

Diff: https://gitlab.com/petsc/petsc/-/compare/v3.25.5...v3.26.2
Changelog: https://petsc.org/release/changes/326/
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/pe/petsc/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 5f9683a762d8..fed479af3a09 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -31,7 +31,8 @@
   withPtScotch ? withCommonDeps && mpiSupport,
   withMumps ? withCommonDeps,
   withP4est ? withFullDeps,
-  withHypre ? withCommonDeps && mpiSupport,
+  # hypre in nixpkgs is built for real scalars only
+  withHypre ? withCommonDeps && mpiSupport && (scalarType == "real"),
   withFftw ? withCommonDeps,
   withSuperLu ? withCommonDeps,
   withSuperLuDist ? withCommonDeps && mpiSupport,
@@ -69,7 +70,7 @@ assert withParmetis -> (withMetis && mpiSupport);
 assert withPtScotch -> (mpiSupport && withZlib);
 assert withScalapack -> mpiSupport;
 assert (withMumps && mpiSupport) -> withScalapack;
-assert withHypre -> mpiSupport;
+assert withHypre -> (mpiSupport && scalarType == "real");
 assert withSuperLuDist -> mpiSupport;
 
 let
@@ -109,11 +110,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "petsc";
-  version = "3.25.5";
+  version = "3.26.2";
 
   src = fetchzip {
     url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${finalAttrs.version}.tar.gz";
-    hash = "sha256-atNPjeL59fJqPMJ4LVS2goh1riyA3ewwMynUA+YPVd4=";
+    hash = "sha256-1hKVA0Sk1jWPTqmMvCEBSghHroYT8kVBeOZMsxB4PCU=";
   };
 
   postPatch = ''
