From: "Liu-bits" <305512939+Liu-bits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xtool: 1.24.0 -> 1.27.0
Date: Thu, 31 Dec 2026 15:08:35 +0000
Message-ID: <609858.patch.0b09a883ebe1@nixpkgs.nixlore.dev>
In-Reply-To: <609858@nixpkgs.nixlore.dev>
References: <609858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609858/commits/0b09a883ebe1fc883899e96a1520b2ee33cc297a
X-GitHub-Login: Liu-bits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtool/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xt/xtool/package.nix b/pkgs/by-name/xt/xtool/package.nix
index 002fd7923b77..b84d0ca72933 100644
--- a/pkgs/by-name/xt/xtool/package.nix
+++ b/pkgs/by-name/xt/xtool/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xtool";
-  version = "1.24.0";
+  version = "1.27.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -51,14 +51,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "xtool-org";
     repo = "xtool";
     tag = finalAttrs.version;
-    hash = "sha256-M02JxXLd65daN+/CtpC5jaRw/Pv9VKVbCawHvHjFfxw=";
+    hash = "sha256-4jiNluljk6u5649jeTQ9Nu4ll9Q3uEgBo3qv/BSfrro=";
   };
 
   patches = [ ./sdk-version-overrides.patch ];
 
   swiftpmDeps = fetchSwiftPMDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-8T66nOMEl+agG8dJ2gU7o83sKkyexTMg0qeMR/q9ZS0=";
+    hash = "sha256-yIjOcydSu+iAvGVBGZVTukR2jLhBVb+KDpcUrA0teew=";
   };
 
   nativeBuildInputs = [
@@ -162,7 +162,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xtool.sh";
     changelog = "https://github.com/xtool-org/xtool/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ anish ];
+    maintainers = with lib.maintainers; [
+      anish
+      liu-bits
+    ];
     mainProgram = "xtool";
     platforms = [
       "x86_64-linux"
