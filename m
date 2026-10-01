From: "Izuna Seikatsu" <izuna.seikatsu@ccbluex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] liquidlauncher-unwrapped: 0.7.0 -> 0.7.1
Date: Thu, 01 Oct 2026 16:19:11 +0000
Message-ID: <569083.patch.02f348777b19@nixpkgs.nixlore.dev>
In-Reply-To: <569083@nixpkgs.nixlore.dev>
References: <569083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569083/commits/02f348777b19f0de5b7f385dc4545db3fd4e13b9
X-GitHub-Login: 1zun4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261001161911.dDbvVGAHyk1NRjxBqGEvrw4dEaJ1hoYIoJzT94hKKNE@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/liquidlauncher-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
index 209667d16d42..8dab694d61d2 100644
--- a/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
@@ -17,13 +17,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "liquidlauncher-unwrapped";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "CCBlueX";
     repo = "LiquidLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XNTXZuUYoDnfN0NrAjRyCPstA5/vZYWNc9jlfuaVl/Y=";
+    hash = "sha256-hwNXrC3Zg0uOZiS124FSiv3X5EgB8d44vL9ypjQdt9k=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -67,7 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
-  cargoHash = "sha256-cw7KMBtwF6/s9oTVG9LajbWjJrYHQ3j2akdUOm6pix0=";
+  cargoHash = "sha256-TGIue9NkgF2X7uDbrhrpyGag2vNdsjzOmLURzVS6Ghw=";
 
   postPatch = ''
     cp -r ${finalAttrs.node_modules}/node_modules .
