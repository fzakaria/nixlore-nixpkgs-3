From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skytemple: fix pillow 13 compatibility
Date: Tue, 29 Dec 2026 11:11:26 +0000
Message-ID: <608882.patch.0e3cb059dcb9@nixpkgs.nixlore.dev>
In-Reply-To: <608882@nixpkgs.nixlore.dev>
References: <608882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608882/commits/0e3cb059dcb9c9866e4dfdc25ca81111c721e77d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31399c201002357224f6269ced38db1333151b41)
---
 pkgs/by-name/sk/skytemple/package.nix     |  6 ++
 pkgs/by-name/sk/skytemple/pillow-13.patch | 73 +++++++++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/sk/skytemple/pillow-13.patch

diff --git a/pkgs/by-name/sk/skytemple/package.nix b/pkgs/by-name/sk/skytemple/package.nix
index 3b1d4d60997c..a08fc27afcc4 100644
--- a/pkgs/by-name/sk/skytemple/package.nix
+++ b/pkgs/by-name/sk/skytemple/package.nix
@@ -20,6 +20,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-jdiZLDQEfYESgpe7F5X/odkgXnvjhvfFArrpt4bpPbo=";
   };
 
+  patches = [
+    # Fix compatibility with Pillow 13, pending upstream inclusion:
+    # https://github.com/SkyTemple/skytemple/pull/854
+    ./pillow-13.patch
+  ];
+
   build-system = with python3Packages; [ setuptools ];
 
   buildInputs = [
diff --git a/pkgs/by-name/sk/skytemple/pillow-13.patch b/pkgs/by-name/sk/skytemple/pillow-13.patch
new file mode 100644
index 000000000000..70d190665093
--- /dev/null
+++ b/pkgs/by-name/sk/skytemple/pillow-13.patch
@@ -0,0 +1,73 @@
+From 31fa5972543795beb28bdb41217a29a84b836e3a Mon Sep 17 00:00:00 2001
+From: Marius DAVID <git@mariusdavid.fr>
+Date: Wed, 18 Nov 2026 22:21:11 +0100
+Subject: [PATCH] fixes for pillow 13.0.0
+
+---
+ skytemple/module/dungeon_graphics/widget/dungeon_bg.py | 2 +-
+ skytemple/module/dungeon_graphics/widget/tileset.py    | 2 +-
+ skytemple/module/map_bg/widget/bg.py                   | 2 +-
+ skytemple/module/tiled_img/widget/chunk_editor.py      | 4 ++--
+ 4 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/skytemple/module/dungeon_graphics/widget/dungeon_bg.py b/skytemple/module/dungeon_graphics/widget/dungeon_bg.py
+index 27d3f75c3..a8f1d7a70 100644
+--- a/skytemple/module/dungeon_graphics/widget/dungeon_bg.py
++++ b/skytemple/module/dungeon_graphics/widget/dungeon_bg.py
+@@ -390,7 +390,7 @@ def _init_chunk_imgs(self):
+                     pal_for_frame = itertools.chain.from_iterable(
+                         self.dpla.apply_palette_animations(self.dpl.palettes, pal_ani)
+                     )
+-                    chunk_image.putpalette(pal_for_frame)
++                    chunk_image.putpalette(list(pal_for_frame))
+                 ani_frames.append(pil_to_cairo_surface(chunk_image.convert("RGBA")))
+         # TODO: No DPLA animations at different speeds supported at the moment
+         ani_pal11 = 9999
+diff --git a/skytemple/module/dungeon_graphics/widget/tileset.py b/skytemple/module/dungeon_graphics/widget/tileset.py
+index c8e3230b9..249ebb724 100644
+--- a/skytemple/module/dungeon_graphics/widget/tileset.py
++++ b/skytemple/module/dungeon_graphics/widget/tileset.py
+@@ -510,7 +510,7 @@ def _init_chunk_imgs(self):
+                     pal_for_frame = itertools.chain.from_iterable(
+                         self.dpla.apply_palette_animations(self.dpl.palettes, pal_ani)
+                     )
+-                    chunk_image.putpalette(pal_for_frame)
++                    chunk_image.putpalette(list(pal_for_frame))
+                 ani_frames.append(pil_to_cairo_surface(chunk_image.convert("RGBA")))
+         # TODO: No DPLA animations at different speeds supported at the moment
+         ani_pal11 = 9999
+diff --git a/skytemple/module/map_bg/widget/bg.py b/skytemple/module/map_bg/widget/bg.py
+index 021176580..69cd0458a 100644
+--- a/skytemple/module/map_bg/widget/bg.py
++++ b/skytemple/module/map_bg/widget/bg.py
+@@ -702,7 +702,7 @@ def _init_chunk_imgs(self):
+                         # Switch out the palette with that from the palette animation
+                         if has_pal_ani:
+                             pal_for_frame = itertools.chain.from_iterable(self.bpl.apply_palette_animations(pal_ani))
+-                            img.putpalette(pal_for_frame)
++                            img.putpalette(list(pal_for_frame))
+                         # Remove alpha first
+                         img_mask = img.copy()
+                         img_mask.putpalette(MASK_PAL)
+diff --git a/skytemple/module/tiled_img/widget/chunk_editor.py b/skytemple/module/tiled_img/widget/chunk_editor.py
+index 40e7df6bc..d3fb87912 100644
+--- a/skytemple/module/tiled_img/widget/chunk_editor.py
++++ b/skytemple/module/tiled_img/widget/chunk_editor.py
+@@ -126,7 +126,7 @@ def __init__(
+                     # Switch out the palette with that from the palette animation
+                     if has_pal_ani:
+                         pal_for_frame = itertools.chain.from_iterable(self.palettes.apply_palette_animations(pal_ani))
+-                        all_bpc_tiles_for_current_pal.putpalette(pal_for_frame)
++                        all_bpc_tiles_for_current_pal.putpalette(list(pal_for_frame))
+                     pal_ani_tile.append(
+                         [
+                             pil_to_cairo_surface(
+@@ -162,7 +162,7 @@ def __init__(
+                                         pal_for_frame = itertools.chain.from_iterable(
+                                             self.palettes.apply_palette_animations(pal_ani)
+                                         )
+-                                        all_bpc_tiles_for_current_pal.putpalette(pal_for_frame)
++                                        all_bpc_tiles_for_current_pal.putpalette(list(pal_for_frame))
+                                     bpa_ani_tile.append(
+                                         pil_to_cairo_surface(
+                                             frame.crop(
