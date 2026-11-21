From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.coffea: 2026.11.0 -> 2026.12.0
Date: Sat, 21 Nov 2026 12:31:55 +0000
Message-ID: <591265.patch.0918c2979d01@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/0918c2979d01d0d2fcccc89cae83db465eec8be4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/coffea/compare/v2026.11.0...v2026.12.0

Changelog: https://github.com/scikit-hep/coffea/releases/tag/v2026.12.0
---
 pkgs/development/python-modules/coffea/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index b7fabb29bc96..3d365e7fbaf5 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -44,14 +44,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coffea";
-  version = "2026.11.0";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "coffea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LYfZR36HEmNrv4iB0CDdrFz5d5tlVAT5OvcyXPxLsxI=";
+    hash = "sha256-UseZ9Ek3NuIQquZJYfHdyMuMxDIW3TBSPfxjR7bXNkI=";
   };
 
   build-system = [
@@ -106,10 +106,6 @@ buildPythonPackage (finalAttrs: {
     # https://github.com/scikit-hep/coffea/issues/1246
     "test_packed_selection_cutflow_dak" # cutflow.npz
     "test_packed_selection_nminusone_dak" # nminusone.npz
-
-    # vector>=1.9.1 no longer "overtouches" phi columns (scikit-hep/vector#773),
-    # but the expected column list still includes Electron_phi and Muon_phi
-    "test_tracing_nanoevents"
   ];
 
   __darwinAllowLocalNetworking = true;
