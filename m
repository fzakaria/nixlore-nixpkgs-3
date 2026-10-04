From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/52] framework-settings: 1.0.0 -> 1.1.0
Date: Sun, 04 Oct 2026 18:44:13 +0000
Message-ID: <570239.patch.91e759b98a6c@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/91e759b98a6c5017f86e1454a6f435325fa11b3c
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-settings/frameworkd.nix | 2 +-
 pkgs/by-name/fr/framework-settings/package.nix    | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/framework-settings/frameworkd.nix b/pkgs/by-name/fr/framework-settings/frameworkd.nix
index 4585ac6e5755..ce6d8d2ffb35 100644
--- a/pkgs/by-name/fr/framework-settings/frameworkd.nix
+++ b/pkgs/by-name/fr/framework-settings/frameworkd.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage {
   __structuredAttrs = true;
   strictDeps = true;
 
-  cargoHash = "sha256-9ij55dKL6GAcSB+Dh5GsorjF5GWYvdeF1FHMKmT3R+8=";
+  cargoHash = "sha256-E0VWW/43c/qT/bYUjputx03w5vdl7cM4XM3+/LdjSbI=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
diff --git a/pkgs/by-name/fr/framework-settings/package.nix b/pkgs/by-name/fr/framework-settings/package.nix
index 5549ba891d41..63abc7e671e8 100644
--- a/pkgs/by-name/fr/framework-settings/package.nix
+++ b/pkgs/by-name/fr/framework-settings/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "framework-settings";
-  version = "1.0.0";
+  version = "1.1.0";
   dontWrapQtApps = !withGui;
 
   src = fetchFromGitHub {
     owner = "flamingspaz";
     repo = "framework-settings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HreJQwrk1g6KpA6NTeIEph6ijHNd3jqov1wV2Vb7uh8=";
+    hash = "sha256-PT16m6qaNsqelpAjKGDgI5BekYbYiqoXu2xeBfhm9y8=";
   };
 
   __structuredAttrs = true;
