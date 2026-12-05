From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] powermanga: fix build on darwin
Date: Sat, 05 Dec 2026 12:19:02 +0000
Message-ID: <597910.patch.d2ec8cbefe68@nixpkgs.nixlore.dev>
In-Reply-To: <597910@nixpkgs.nixlore.dev>
References: <597910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597910/commits/d2ec8cbefe6814892141b2ff8bfce4113cbc949f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/powermanga/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index f3fc3549412d..547a570d6c48 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -19,6 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MKm+vzoZHS8Iu2bFxBHFUtRlFlXJJQli4gFI3ugpJh0=";
   };
 
+  # upstream's FindSDL2 splits "-framework Cocoa", so CMake links -lCocoa
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace cmake/sdl2/FindSDL2.cmake \
+      --replace-fail 'set(SDL2_LIBRARIES ''${SDL2_LIBRARIES} -framework Cocoa)' \
+        'set(SDL2_LIBRARIES ''${SDL2_LIBRARIES} "-framework Cocoa")'
+  '';
+
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -76,6 +83,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
