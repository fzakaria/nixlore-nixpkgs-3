From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zsnes2: add darwin support
Date: Tue, 22 Dec 2026 14:37:13 +0000
Message-ID: <605995.patch.309fe112a4d9@nixpkgs.nixlore.dev>
In-Reply-To: <605995@nixpkgs.nixlore.dev>
References: <605995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605995/commits/309fe112a4d94c6bbec79067083192bc6f621cb1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/zs/zsnes2/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zs/zsnes2/package.nix b/pkgs/by-name/zs/zsnes2/package.nix
index 4270ac5baca7..4eebcf4a969e 100644
--- a/pkgs/by-name/zs/zsnes2/package.nix
+++ b/pkgs/by-name/zs/zsnes2/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  desktopToDarwinBundle,
   pkg-config,
   python3,
   libGL,
@@ -30,13 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     python3
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   buildInputs = [
-    libGL
     libpng
-    pipewire
     sdl3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    pipewire
   ];
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
@@ -61,6 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
     mainProgram = "zsnes";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
