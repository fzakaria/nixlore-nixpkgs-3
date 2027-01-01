From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] proxmark3: use lua5_4
Date: Fri, 01 Jan 2027 23:12:01 +0000
Message-ID: <610349.patch.9226ce27aba3@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/9226ce27aba3c3414f28718155ef477d71c675a5
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The client Makefile only looks up the lua5.4 pkg-config module, so the
lua5_2_compat input was ignored and the bundled Lua 5.4.7 was built instead.
FORCELUASYSTEM=1 makes the build fail instead of silently falling back.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/proxmark3/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/proxmark3/package.nix b/pkgs/by-name/pr/proxmark3/package.nix
index ddc34bc0d718..f6c03c2f5518 100644
--- a/pkgs/by-name/pr/proxmark3/package.nix
+++ b/pkgs/by-name/pr/proxmark3/package.nix
@@ -10,7 +10,7 @@
   jansson,
   gd,
   whereami,
-  lua5_2_compat,
+  lua5_4,
   lz4,
   udevCheckHook,
   nix-update-script,
@@ -31,9 +31,6 @@
   hardwarePlatformExtras ? lib.optionalString withBlueshark "BTADDON",
   standalone ? "LF_SAMYRUN",
 }:
-let
-  lua = lua5_2_compat;
-in
 assert withBlueshark -> withBluez;
 assert withBluez -> stdenv.hostPlatform.isLinux;
 stdenv.mkDerivation (finalAttrs: {
@@ -73,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     gd
     lz4
     whereami
-    lua
+    lua5_4
   ]
   ++ lib.optional withGui libsForQt5.qtbase
   ++ lib.optional withPython python3
@@ -86,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PLATFORM_EXTRAS=${hardwarePlatformExtras}"
     "STANDALONE=${standalone}"
     "USE_BREW=0"
+    "FORCELUASYSTEM=1"
   ]
   ++ lib.optional withSmall "PLATFORM_SIZE=256"
   ++ map (x: "SKIP_${x}=1") withoutFunctions;
