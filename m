From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rift-wm: 0.8.5 -> 0.9.6
Date: Mon, 28 Dec 2026 12:26:35 +0000
Message-ID: <608450.patch.41749853dfcd@nixpkgs.nixlore.dev>
In-Reply-To: <608450@nixpkgs.nixlore.dev>
References: <608450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608450/commits/41749853dfcdc885964c91ed2233e4165b60b5ff
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/acsandmann/rift/compare/v0.8.5...v0.9.6

Changelog: https://github.com/acsandmann/rift/releases/tag/v0.9.6
---
 pkgs/by-name/ri/rift-wm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
index c08c97c5e3b5..ffbe5dfef853 100644
--- a/pkgs/by-name/ri/rift-wm/package.nix
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -8,21 +8,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rift-wm";
-  version = "0.8.5";
+  version = "0.9.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "acsandmann";
     repo = "rift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5DBFfe4WIbFRg1hCg61h33QMvORrLkA6iHBSmUA2LJo=";
+    hash = "sha256-Bx0vQN4wFDe+tUjVxbkx2Tz4FOoBxrJf1XxrqXzeCw8=";
   };
 
   nativeBuildInputs = [
     apple-sdk
   ];
 
-  cargoHash = "sha256-UbXSHPfv69Pq7X/JWAwK4mf2Kx9Reap35ubgUzKrnME=";
+  cargoHash = "sha256-GcFJFUOvCHw4MYhUrN8BHrPd6/NmDBZV7rzm7oGO4BU=";
   useNextest = true; # CI uses nextest.
 
   passthru.updateScript = nix-update-script { };
