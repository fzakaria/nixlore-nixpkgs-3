From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ecapture: use finalAttrs
Date: Thu, 24 Dec 2026 10:58:25 +0000
Message-ID: <606856.patch.15659491579e@nixpkgs.nixlore.dev>
In-Reply-To: <606856@nixpkgs.nixlore.dev>
References: <606856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606856/commits/15659491579ec759e993ec91e9f510d9ed1caf0a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecapture/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
index 47db09271eb6..760b23ed0b79 100644
--- a/pkgs/by-name/ec/ecapture/package.nix
+++ b/pkgs/by-name/ec/ecapture/package.nix
@@ -30,14 +30,14 @@ let
     ];
   });
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "ecapture";
   version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "gojue";
     repo = "ecapture";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-GWz+zlaP+kNF0G3hZJ2GJXusihGgEpxVdOlgAiHIH4s=";
     fetchSubmodules = true;
   };
@@ -136,7 +136,7 @@ buildGoModule rec {
 
   meta = {
     description = "Capture SSL/TLS text content without CA certificate Using eBPF";
-    changelog = "https://github.com/gojue/ecapture/releases/tag/v${version}";
+    changelog = "https://github.com/gojue/ecapture/releases/tag/v${finalAttrs.version}";
     homepage = "https://ecapture.cc";
     platforms = [
       "x86_64-linux"
@@ -146,4 +146,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
     mainProgram = "ecapture";
   };
-}
+})
