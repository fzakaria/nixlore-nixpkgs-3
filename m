From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.skytemple-files: Add patch for compatibility with pillow 13.0.0
Date: Wed, 18 Nov 2026 21:56:27 +0000
Message-ID: <590094.patch.c1702734e1a1@nixpkgs.nixlore.dev>
In-Reply-To: <590094@nixpkgs.nixlore.dev>
References: <590094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590094/commits/c1702734e1a1a5ece88b7596afdc82b8db9545ec
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skytemple-files/default.nix               |  5 ++
 .../skytemple-files/pillow-13.0.0.patch       | 84 +++++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/skytemple-files/pillow-13.0.0.patch

diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
index da4073032608..e2045805d209 100644
--- a/pkgs/development/python-modules/skytemple-files/default.nix
+++ b/pkgs/development/python-modules/skytemple-files/default.nix
@@ -46,6 +46,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-s7r6wS7H19+is3CFr+dLaTiq0N/gaO/8IFknmr+OAJk=";
   };
 
+  patches = [
+    # from https://github.com/SkyTemple/skytemple-files/pull/593, fix compatibility with pillow >= 13.0.0
+    ./pillow-13.0.0.patch
+  ];
+
   postPatch = ''
     substituteInPlace \
       skytemple_files/patch/arm_patcher.py \
diff --git a/pkgs/development/python-modules/skytemple-files/pillow-13.0.0.patch b/pkgs/development/python-modules/skytemple-files/pillow-13.0.0.patch
new file mode 100644
index 000000000000..af0f53b2b3f3
--- /dev/null
+++ b/pkgs/development/python-modules/skytemple-files/pillow-13.0.0.patch
@@ -0,0 +1,84 @@
+From b9ef40dc9e080b762e7e7332cfd922d893868e31 Mon Sep 17 00:00:00 2001
+From: Marius DAVID <git@mariusdavid.fr>
+Date: Wed, 18 Nov 2026 22:18:41 +0100
+Subject: [PATCH] update pillow to 13.0.0
+
+---
+ requirements.txt                      | 3 +--
+ skytemple_files/common/tiled_image.py | 6 +++---
+ skytemple_files/common/util.py        | 3 ++-
+ 3 files changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/requirements.txt b/requirements.txt
+index 6f90c7ae..a9c5efab 100644
+--- a/requirements.txt
++++ b/requirements.txt
+@@ -1,7 +1,7 @@
+ pmdsky-debug-py==10.0.48
+ ndspy==4.2.0
+ range-typed-integers==1.0.1
+-Pillow==10.4.0
++Pillow==13.0.0
+ appdirs==1.4.4
+ git+https://github.com/skytemple/skytemple-rust@master#egg=skytemple_rust
+ explorerscript==0.2.2
+@@ -11,7 +11,6 @@ graphql-core>=3.2.0
+ aiohttp[speedups]
+ lru-dict==1.3.0
+ skytemple-3rdparty-typestubs==1.1.1
+-types-Pillow==10.2.0.20240324
+ types-setuptools
+ pytest
+ ruff
+diff --git a/skytemple_files/common/tiled_image.py b/skytemple_files/common/tiled_image.py
+index 5e906a45..e1278cad 100644
+--- a/skytemple_files/common/tiled_image.py
++++ b/skytemple_files/common/tiled_image.py
+@@ -145,7 +145,7 @@ def to_pil(
+             tile_data = tiles[0]
+         # Since our PIL image has one big flat palette, we need to calculate the offset to that
+         pal_start_offset = number_of_cols_per_pal * tile_mapping.pal_idx
+-        for idx, pal in enumerate(iter_fn(tile_data)):
++        for idx, pal in enumerate(iter_fn(bytes(tile_data))):
+             real_pal = pal_start_offset + pal
+             x_in_tile, y_in_tile = _px_pos_flipped(
+                 idx % tile_dim,
+@@ -164,7 +164,7 @@ def to_pil(
+ 
+     im = Image.frombuffer("P", (img_width, img_height), pil_img_data, "raw", "P", 0, 1)
+ 
+-    im.putpalette(chain.from_iterable(palettes))
++    im.putpalette(list(chain.from_iterable(palettes)))
+     return im
+ 
+ 
+@@ -267,7 +267,7 @@ def from_pil(
+         )
+ 
+     # Build new palette
+-    new_palette = memoryview(pil.palette.palette)
++    new_palette = pil.palette.palette
+     palettes: list[list[int]] = []
+     for i, col in enumerate(new_palette):
+         if i % (single_palette_size * 3) == 0:
+diff --git a/skytemple_files/common/util.py b/skytemple_files/common/util.py
+index d15fc3ba..cd07f953 100644
+--- a/skytemple_files/common/util.py
++++ b/skytemple_files/common/util.py
+@@ -15,6 +15,7 @@
+ #  You should have received a copy of the GNU General Public License
+ #  along with SkyTemple.  If not, see <https://www.gnu.org/licenses/>.
+ from __future__ import annotations
++from PIL.Image import Dither
+ 
+ import atexit
+ import bisect
+@@ -758,7 +759,7 @@ def simple_quant(img: Image.Image, can_have_transparency: bool = True) -> Image.
+         if img.mode != "RGB":
+             img = img.convert("RGB")
+         transparency_map = [False for px in img.getdata()]
+-    qimg = img.quantize(15, dither=0)
++    qimg = img.quantize(15, dither=Dither.NONE)
+     # Get the original palette and add the transparent color
+     qimg.putpalette([0, 0, 0] + qimg.getpalette()[:762])  # type: ignore
+     # Shift up all pixel values by 1 and add the transparent pixels
