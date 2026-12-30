From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] amiberry: make the non-commercial IPF decoder optional
Date: Wed, 30 Dec 2026 12:45:14 +0000
Message-ID: <609413.patch.94ce0925c3fa@nixpkgs.nixlore.dev>
In-Reply-To: <609413@nixpkgs.nixlore.dev>
References: <609413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609413/commits/94ce0925c3fa73f07a50d0f4378f3deda08d497b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/am/amiberry/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index b042058073f0..afc55f44875c 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -17,6 +17,9 @@
   sdl3,
   sdl3-image,
   zstd,
+  # IPF disk images, only free for non-commercial use
+  withCapsimage ? false,
+  capsimage,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,6 +56,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # the bundled capsimage is only free for non-commercial use
+  postInstall = ''
+    rm $out/lib/amiberry/libcapsimage.so
+  ''
+  + lib.optionalString withCapsimage ''
+    ln -s ${capsimage}/lib/libcapsimage.so $out/lib/amiberry/
+  '';
+
   meta = {
     homepage = "https://github.com/BlitterStudio/amiberry";
     changelog = "https://github.com/BlitterStudio/amiberry/releases/tag/v${finalAttrs.version}";
