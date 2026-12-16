From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 16 Dec 2026 00:17:06 +0000
Message-ID: <603008.patch.e56cb36b5b5c@nixpkgs.nixlore.dev>
In-Reply-To: <603008@nixpkgs.nixlore.dev>
References: <603008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603008/commits/e56cb36b5b5c150e7eba33f3fd950014b98fa4b7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk4/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
index de84e7601427..318b696714ab 100644
--- a/pkgs/by-name/gt/gtk4/package.nix
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -187,10 +187,12 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     # ../docs/tools/shooter.c:4:10: fatal error: 'cairo-xlib.h' file not found
     (lib.mesonBool "documentation" x11Support)
-    "-Dbuild-tests=false"
+    (lib.mesonBool "build-tests" false)
     (lib.mesonEnable "tracker" trackerSupport)
     (lib.mesonBool "broadway-backend" broadwaySupport)
     (lib.mesonEnable "vulkan" vulkanSupport)
@@ -214,7 +216,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # this conditional gates the installation of share/gsettings-schemas/.../glib-2.0/schemas/gschemas.compiled.
     substituteInPlace meson.build \
-      --replace 'if not meson.is_cross_build()' 'if ${lib.boolToString compileSchemas}'
+      --replace-fail 'if not meson.is_cross_build()' 'if ${lib.boolToString compileSchemas}'
 
     files=(
       build-aux/meson/gen-profile-conf.py
@@ -278,6 +280,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Multi-platform toolkit for creating graphical user interfaces";
     longDescription = ''
