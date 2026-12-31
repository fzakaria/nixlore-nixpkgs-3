From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uzdoom: add enableUnfree option, exclude non-free assets by default
Date: Thu, 31 Dec 2026 21:53:16 +0000
Message-ID: <609968.patch.3fa040d2f880@nixpkgs.nixlore.dev>
In-Reply-To: <609968@nixpkgs.nixlore.dev>
References: <609968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609968/commits/3fa040d2f880aa82338a245b810aa418b28ed0b0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/uz/uzdoom/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index 15ed8ff4d5d8..7462969010ee 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -20,6 +20,9 @@
   sdl2-compat,
   vulkan-headers,
   vulkan-loader,
+  # Whether to include brightmaps, widescreen graphics and fonts, which are
+  # based on copyrighted game content and must not be sold
+  enableUnfree ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -71,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "BUILD_NONFREE" enableUnfree)
     (lib.cmakeBool "DYN_MPG123" false)
     (lib.cmakeBool "DYN_OPENAL" false)
     (lib.cmakeBool "DYN_SNDFILE" false)
@@ -121,7 +125,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://zdoom.org";
     changelog = "https://github.com/UZDoom/UZDoom/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
+    license = [
+      lib.licenses.gpl3Plus
+    ]
+    ++ lib.optional enableUnfree lib.licenses.unfreeRedistributable;
     maintainers = with lib.maintainers; [
       Gliczy
       keenanweaver
