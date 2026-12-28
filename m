From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-matter-hub: 2.1.1 -> 2.2.0
Date: Mon, 28 Dec 2026 15:45:15 +0000
Message-ID: <608546.patch.692a1a472f1a@nixpkgs.nixlore.dev>
In-Reply-To: <608546@nixpkgs.nixlore.dev>
References: <608546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608546/commits/692a1a472f1a01ab2ae513652542a59fdc8efc88
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/RiDDiX/home-assistant-matter-hub/releases/tag/v2.2.0
---
 pkgs/by-name/ho/home-assistant-matter-hub/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
index 6ddc026f1bc1..a177465a5284 100644
--- a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
+++ b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-assistant-matter-hub";
-  version = "2.1.1";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "RiDDiX";
     repo = "home-assistant-matter-hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l4ws0/55y/NN1tLrLHBW7wVMUE5zGBM1vObQjhvBIKw=";
+    hash = "sha256-TMXLw4dwgrPk6rMQYXXYYAmGTdbzmGF207N+RWGy+pM=";
   };
 
   # The bundled cli.js imports transitive dependencies (e.g. @noble/curves)
@@ -38,8 +38,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-NSe4jquqpkCs4hYPmgyqpKRO3oiBK69XN4TsdRKNRd4=";
+    fetcherVersion = 5;
+    hash = "sha256-NzGFWSk9UK74Me1nkuBeeYXTwSV3mvj2P3bEiHgu6sk=";
   };
 
   __structuredAttrs = true;
