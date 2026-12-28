From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rift-wm: 0.9.5 -> 0.9.6
Date: Mon, 28 Dec 2026 12:26:35 +0000
Message-ID: <608450.patch.b8f9e0a7e6bc@nixpkgs.nixlore.dev>
In-Reply-To: <608450@nixpkgs.nixlore.dev>
References: <608450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608450/commits/b8f9e0a7e6bc25222842d0f6f46290069d0ac86a
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/acsandmann/rift/compare/v0.9.5...v0.9.6

Changelog: https://github.com/acsandmann/rift/releases/tag/v0.9.6
---
 pkgs/by-name/ri/rift-wm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
index 5b68ff5a34cf..ffbe5dfef853 100644
--- a/pkgs/by-name/ri/rift-wm/package.nix
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -8,21 +8,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rift-wm";
-  version = "0.9.5";
+  version = "0.9.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "acsandmann";
     repo = "rift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HjZZikASNTjsfmA8pj+1lNu0N2ORFyNevWE8sV1KT90=";
+    hash = "sha256-Bx0vQN4wFDe+tUjVxbkx2Tz4FOoBxrJf1XxrqXzeCw8=";
   };
 
   nativeBuildInputs = [
     apple-sdk
   ];
 
-  cargoHash = "sha256-+ZwH33khRkXmXKgh3qdGOl2563ICifgcrYskOS1ScVU=";
+  cargoHash = "sha256-GcFJFUOvCHw4MYhUrN8BHrPd6/NmDBZV7rzm7oGO4BU=";
   useNextest = true; # CI uses nextest.
 
   passthru.updateScript = nix-update-script { };
