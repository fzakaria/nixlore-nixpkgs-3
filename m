From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sone: 0.24.0 -> 0.25.1
Date: Fri, 25 Dec 2026 16:24:37 +0000
Message-ID: <607283.patch.cf720d975a36@nixpkgs.nixlore.dev>
In-Reply-To: <607283@nixpkgs.nixlore.dev>
References: <607283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607283/commits/cf720d975a368ed7e352cfe79faf764bb304183e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lullabyX/sone/compare/v0.24.0...v0.25.1

Changelog: https://github.com/lullabyX/sone/releases/tag/v0.25.1
---
 pkgs/by-name/so/sone/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sone/package.nix b/pkgs/by-name/so/sone/package.nix
index be320760128f..c96c258f6c35 100644
--- a/pkgs/by-name/so/sone/package.nix
+++ b/pkgs/by-name/so/sone/package.nix
@@ -26,22 +26,22 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sone";
-  version = "0.24.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "lullabyX";
     repo = "sone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HBgW0lgd946l2eJuYI5+7TGUfp0MXpGPvKeDBHYi95E=";
+    hash = "sha256-jLRXmuOlkIgEO7JfgbMZgqemXVohyEhY9+J34WPjUkU=";
   };
 
-  cargoHash = "sha256-9T9DDKfCFFpGDYVknuzO7Dj3oGtKXyfdlDuWNn31cks=";
+  cargoHash = "sha256-gXI1JzhK/JNEgYGGJmLrl82OfutV/08lMqacS+Fhhts=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-zaX+fsEWaNmgL2Ib3LG5+k2AYbJO/QexXnOtQeHaCDk=";
+    hash = "sha256-VgmYTz8dZp80D0YAgk+rrN9qHcj+fVeZl3uUVmWPvuY=";
   };
 
   nativeBuildInputs = [
