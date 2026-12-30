From: "vk-hr" <viktor.harhatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] zoes: 0.1.110 -> 0.1.111
Date: Wed, 30 Dec 2026 13:45:13 +0000
Message-ID: <609436.patch.8e59c44d11ec@nixpkgs.nixlore.dev>
In-Reply-To: <609436@nixpkgs.nixlore.dev>
References: <609436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609436/commits/8e59c44d11ecb1d781beeae27a5948784e3ece63
X-GitHub-Login: vk-hr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-astra)
---
 pkgs/by-name/zo/zoes/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zo/zoes/package.nix b/pkgs/by-name/zo/zoes/package.nix
index 70a6a25881e4..fb97a7711732 100644
--- a/pkgs/by-name/zo/zoes/package.nix
+++ b/pkgs/by-name/zo/zoes/package.nix
@@ -31,12 +31,12 @@
   copyDesktopItems,
 }:
 let
-  version = "0.1.110";
+  version = "0.1.111";
   src = fetchFromGitHub {
     owner = "usezoes";
     repo = "zoes";
     tag = "v${version}";
-    hash = "sha256-BsnpiwfqinK6RPLPy+Q/klJAuhZM1ZAqB2v4l/l0QEY=";
+    hash = "sha256-EHbYLtUszEDJkOpvy8vMyI15rsFeNSdH6GdmdHJL9UY=";
   };
 
   linkGhostty = ''
@@ -51,7 +51,7 @@ let
     inherit version src;
     modRoot = "packages/pocketd";
     subPackages = [ "cmd/pocketd" ];
-    vendorHash = "sha256-e5pVqYJ7EABmo4xSxkS/ZRPXxA0fUgPSr0KRlctG1r4=";
+    vendorHash = "sha256-uydMb8TTA4UXdJIy3u8QuDxRGTjiiRBNxOFcFC/8g1Q=";
     ldflags = [
       "-s"
       "-w"
@@ -104,7 +104,7 @@ rustPlatform.buildRustPackage {
   inherit version src;
   cargoRoot = "packages/desktop";
   buildAndTestSubdir = "packages/desktop";
-  cargoHash = "sha256-NLsngX18GLuoxkKh5OeVVWs6BpjMza0+O31lPznNiK0=";
+  cargoHash = "sha256-wUV0zJKNyiRUamyBz08sgt2sxW+1E5paqV6HknCUsBU=";
   cargoBuildFlags = [
     "-p"
     "pocket"
