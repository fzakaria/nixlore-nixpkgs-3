From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] soundfont-fluid: 3 -> 3.1
Date: Thu, 24 Dec 2026 03:00:52 +0000
Message-ID: <606757.patch.2278d5957388@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/2278d5957388d47b0ce94ca878be2584139ca92b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tracker.debian.org/pkg/fluid-soundfont
---
 doc/release-notes/rl-2705.section.md        |  4 +++
 pkgs/by-name/so/soundfont-fluid/package.nix | 30 +++++++++++++--------
 2 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f0b1dbf3b9fa..b40eab043b78 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -103,6 +103,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `soundfont-fluid` now ships Frank Wen's original FluidR3 3.1 release as `FluidR3_GM.sf2` and `FluidR3_GS.sf2`.
+  `FluidR3_GM2-2.sf2` is now a symlink to `FluidR3_GM.sf2` for backward compatibility.
+  The MuseScore-edited version is available as `soundfont-fluid-musescore`.
+
 - `zoom-us`'s `*XdgDesktopPortalSupport` arguments are deprecated in favor of `targetPkgs`.
 
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
diff --git a/pkgs/by-name/so/soundfont-fluid/package.nix b/pkgs/by-name/so/soundfont-fluid/package.nix
index 65fb2750e9b3..a63268f7c59e 100644
--- a/pkgs/by-name/so/soundfont-fluid/package.nix
+++ b/pkgs/by-name/so/soundfont-fluid/package.nix
@@ -1,29 +1,37 @@
 {
   lib,
-  stdenv,
   fetchurl,
+  stdenvNoCC,
 }:
 
-stdenv.mkDerivation {
-  pname = "Fluid";
-  version = "3";
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "soundfont-fluid";
+  version = "3.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
-    url = "https://ftp.osuosl.org/pub/musescore/soundfont/fluid-soundfont.tar.gz";
-    sha256 = "1f96bi0y6rms255yr8dfk436azvwk66c99j6p43iavyq8jg7c5f8";
+    url = "mirror://debian/pool/main/f/fluid-soundfont/fluid-soundfont_${finalAttrs.version}.orig.tar.gz";
+    hash = "sha256-JiGsqhx45KvbJL3RYyMMxXfmEnaTbWqm4xgFghQvA0M=";
   };
 
-  sourceRoot = ".";
-
   installPhase = ''
-    install -Dm644 "FluidR3 GM2-2.SF2" $out/share/soundfonts/FluidR3_GM2-2.sf2
+    runHook preInstall
+
+    install -Dm444 -t $out/share/soundfonts FluidR3_GM.sf2 FluidR3_GS.sf2
+    ln -s FluidR3_GM.sf2 $out/share/soundfonts/FluidR3_GM2-2.sf2
+    install -Dm444 -t $out/share/doc/soundfont-fluid README
+    install -Dm444 -t $out/share/licenses/soundfont-fluid COPYING
+
+    runHook postInstall
   '';
 
   meta = {
     description = "Frank Wen's pro-quality GM/GS soundfont";
     homepage = "https://www.ibiblio.org/thammer/HammerSound/hs_frontpage.html";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ keenanweaver ];
     platforms = lib.platforms.all;
-    maintainers = [ ];
   };
-}
+})
