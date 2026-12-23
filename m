From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viu: 1.7.0 -> 1.8.0
Date: Wed, 23 Dec 2026 20:18:22 +0000
Message-ID: <606613.patch.e0a08b9cd8c4@nixpkgs.nixlore.dev>
In-Reply-To: <606613@nixpkgs.nixlore.dev>
References: <606613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606613/commits/e0a08b9cd8c4f213d837f99e9344470adf2a2ec7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/viu/package.nix b/pkgs/by-name/vi/viu/package.nix
index ae4bcbdeeda1..49f669fc7722 100644
--- a/pkgs/by-name/vi/viu/package.nix
+++ b/pkgs/by-name/vi/viu/package.nix
@@ -8,19 +8,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "viu";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "atanunq";
     repo = "viu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kHSDLCfkkp9qCTNdWbT33tlnQgyEb57ZRZcWCdYPq7c=";
+    hash = "sha256-PYVOOsoK1SVHK1Ek3FZwmcjvzWTxGijI/SkYd6rC6N4=";
   };
 
   # tests need an interactive terminal
   doCheck = false;
 
-  cargoHash = "sha256-AzvvTGJPVXcietfnnqVwblXfTO+8jDdiFPQs5cTITU4=";
+  cargoHash = "sha256-ATTJxoly4/dbJCexPRa5hfkZ9pqNMRQxa13oKNB0RWQ=";
 
   buildFeatures = lib.optional withSixel "sixel";
   buildInputs = lib.optional withSixel libsixel;
