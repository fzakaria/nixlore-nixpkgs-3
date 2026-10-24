From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty: add x11Support and waylandSupport flags
Date: Sat, 24 Oct 2026 16:05:45 +0000
Message-ID: <578365.patch.2c363469ae7c@nixpkgs.nixlore.dev>
In-Reply-To: <578365@nixpkgs.nixlore.dev>
References: <578365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578365/commits/2c363469ae7cebb17b83b351c682a142c3f36477
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty/package.nix | 32 ++++++++++++++++++---------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index d8b975725224..12fd5a774a67 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -28,24 +28,34 @@
 
   nix-update-script,
   withGraphics ? false,
+  x11Support ? true,
+  waylandSupport ? true,
   versionCheckHook,
 }:
+assert lib.assertMsg (x11Support || waylandSupport)
+  "Disabling both x11 and wayland support will result in both features being compiled, but not able to be used";
 let
   rpathLibs = [
     expat
     fontconfig
     freetype
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libGL
-    libx11
-    libxcursor
-    libxi
-    libxxf86vm
-    libxcb
-    libxkbcommon
-    wayland
-  ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux (
+    [
+      libGL
+      libxkbcommon
+    ]
+    ++ lib.optionals x11Support [
+      libx11
+      libxcursor
+      libxi
+      libxxf86vm
+      libxcb
+    ]
+    ++ lib.optionals waylandSupport [
+      wayland
+    ]
+  );
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alacritty${lib.optionalString withGraphics "-graphics"}";
@@ -89,6 +99,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = rpathLibs;
 
+  buildFeatures = (lib.optional waylandSupport "wayland") ++ (lib.optional x11Support "x11");
+
   outputs = [
     "out"
     "terminfo"
