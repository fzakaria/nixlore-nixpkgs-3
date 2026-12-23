From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sable-next-unwrapped: 26.12.2 -> 26.12.3
Date: Wed, 23 Dec 2026 19:31:49 +0000
Message-ID: <606587.patch.724a7c09d950@nixpkgs.nixlore.dev>
In-Reply-To: <606587@nixpkgs.nixlore.dev>
References: <606587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606587/commits/724a7c09d95082736e20aeff7981aa9afeb6eb37
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sa/sable-next-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
index 05d5cc72a4e6..152518004c71 100644
--- a/pkgs/by-name/sa/sable-next-unwrapped/package.nix
+++ b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
@@ -22,26 +22,26 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "sable-next-unwrapped";
-  version = "26.12.2";
+  version = "26.12.3";
 
   src = fetchFromForgejo {
     domain = "git.sable.moe";
     owner = "SableClient";
     repo = "sable-next";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0xf22GLsgU1ybTClqwzQmNgXhQvCNLRAn5927NObsBQ=";
+    hash = "sha256-J88f+frvZQB99vqD3DnMjZ+6In4iaTA2F1mB2VFLhSA=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-OYIynqOsGq1ulkrYvJtwdhhFgViDgYPK5bAyJyMZLtQ=";
+    hash = "sha256-j901BNA/CR0BGdYZ6P4RaURLhBPir/lC8Y9aNY0PGhU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-YCedJHkanHaOhQa0c9W0A36GO3UjVdeX1xivyX25cQU=";
+    hash = "sha256-R78oHJoICUvvS6F3qkMRV+U5sqdqO4Q1hJbSI6i6q7E=";
   };
 
   nativeBuildInputs = [
