From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rapidraw: 1.7.3 -> 1.7.4
Date: Sat, 19 Dec 2026 11:04:12 +0000
Message-ID: <604608.patch.30e94e55e5f2@nixpkgs.nixlore.dev>
In-Reply-To: <604608@nixpkgs.nixlore.dev>
References: <604608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604608/commits/30e94e55e5f202d87a924aa52cd81a54d0ac9419
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219110412.tOzmd9zbfOkKXK149TVHAtJqFYTAQNAVQ7nWf7TtBeA@z>

Changelog: https://github.com/CyberTimon/RapidRAW/releases/tag/v1.7.4
---
 pkgs/by-name/ra/rapidraw/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 56e4e2774d7e..17ef69ee48f3 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -37,6 +37,7 @@
   gvfs,
   libheif,
   libgphoto2,
+  sqlite,
   ffmpeg_9,
   glib-networking,
   nodejs_24,
@@ -61,20 +62,20 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pbnXF6aCZlHL1EG7OtHMxA2uu7lD3t9Xe/meaBU/9B4=";
+    hash = "sha256-lWKSjZVcBrYAff8FvS+368GziNh2NmFImeCGkKJ4vIw=";
   };
 
-  cargoHash = "sha256-JRq7IdNsrL+vpVP23Q/ONDFgBVm4T+79+DbW/OaVYB8=";
+  cargoHash = "sha256-iQPyA1Qtk1Nq2j4gIasBuxxxBnYM+qqbEPWNNfrzSJg=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-MbecY5iU1Swc1gCPsIaiiOJ2/BZx7j5+qSW9tH5tyKs=";
+    hash = "sha256-93xAj6PYUJHG70Ngv3W/WLMoqyZqZ0QqBLVy5AXMCkw=";
   };
 
   nativeBuildInputs = [
@@ -118,6 +119,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     onnxruntime
     wrapGAppsHook4
     libgphoto2
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1
