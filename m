From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gopher64: fix launch on X11
Date: Thu, 24 Dec 2026 14:59:34 +0000
Message-ID: <606946.patch.8b68ba05c272@nixpkgs.nixlore.dev>
In-Reply-To: <606946@nixpkgs.nixlore.dev>
References: <606946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606946/commits/8b68ba05c272d0063d975daf9a574239de09f73e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/go/gopher64/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index f97f6f02d0ca..0a33ca2898d6 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -12,6 +12,8 @@
   # buildInputs
   aws-lc,
   fontconfig,
+  libx11,
+  libxkbcommon,
   moltenvk,
   sdl3,
   sdl3-ttf,
@@ -99,7 +101,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postFixup =
     lib.optionalString stdenv.hostPlatform.isLinux ''
       patchelf "$out/bin/gopher64" \
-        --add-rpath "${lib.makeLibraryPath [ vulkan-loader ]}"
+        --add-rpath "${
+          lib.makeLibraryPath [
+            libx11
+            libxkbcommon
+            vulkan-loader
+          ]
+        }"
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       install_name_tool $out/Applications/Gopher64.app/Contents/MacOS/gopher64 \
