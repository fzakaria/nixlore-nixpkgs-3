From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] framework-settings: 1.0.0 -> 1.1.0
Date: Tue, 29 Dec 2026 09:29:49 +0000
Message-ID: <608854.patch.5958ee2a365f@nixpkgs.nixlore.dev>
In-Reply-To: <608854@nixpkgs.nixlore.dev>
References: <608854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608854/commits/5958ee2a365ff4fb7e9a4f50896101384307c666
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 754fd85a5f1f84d72ce2cc5fb139fb93a16acd8a)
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
