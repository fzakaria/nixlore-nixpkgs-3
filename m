From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] framework-settings: 1.1.0 -> 1.2.0
Date: Tue, 29 Dec 2026 09:29:50 +0000
Message-ID: <608854.patch.055c40bf9567@nixpkgs.nixlore.dev>
In-Reply-To: <608854@nixpkgs.nixlore.dev>
References: <608854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608854/commits/055c40bf9567135fb61ae59f0b168da67191823f
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7da529c43bbeafbae6517eafaf199064d00fb5ec)
---
 pkgs/by-name/fr/framework-settings/frameworkd.nix | 2 +-
 pkgs/by-name/fr/framework-settings/package.nix    | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/framework-settings/frameworkd.nix b/pkgs/by-name/fr/framework-settings/frameworkd.nix
index ce6d8d2ffb35..77bda95db017 100644
--- a/pkgs/by-name/fr/framework-settings/frameworkd.nix
+++ b/pkgs/by-name/fr/framework-settings/frameworkd.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage {
   __structuredAttrs = true;
   strictDeps = true;
 
-  cargoHash = "sha256-E0VWW/43c/qT/bYUjputx03w5vdl7cM4XM3+/LdjSbI=";
+  cargoHash = "sha256-tatoEdjnCckSj73HtKfeP/7ShE5jGRFT3SUkeiP1+W8=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
diff --git a/pkgs/by-name/fr/framework-settings/package.nix b/pkgs/by-name/fr/framework-settings/package.nix
index 63abc7e671e8..5d1076b3be71 100644
--- a/pkgs/by-name/fr/framework-settings/package.nix
+++ b/pkgs/by-name/fr/framework-settings/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "framework-settings";
-  version = "1.1.0";
+  version = "1.2.0";
   dontWrapQtApps = !withGui;
 
   src = fetchFromGitHub {
     owner = "flamingspaz";
     repo = "framework-settings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PT16m6qaNsqelpAjKGDgI5BekYbYiqoXu2xeBfhm9y8=";
+    hash = "sha256-hNcrGZL2Mr0hwLiydOg1b3itxI/CTjblusRbbBZeW6Y=";
   };
 
   __structuredAttrs = true;
