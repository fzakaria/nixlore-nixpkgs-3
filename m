From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skytemple-files: fix build
Date: Wed, 30 Dec 2026 14:54:07 +0000
Message-ID: <609461.patch.3225ac521a8a@nixpkgs.nixlore.dev>
In-Reply-To: <609461@nixpkgs.nixlore.dev>
References: <609461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609461/commits/3225ac521a8a7c4025a4e2450b99c8060d1c45ab
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit db36362f193fe98d3104032f3f1c38db529b604a)
---
 .../skytemple-files/default.nix               |  6 +++
 .../skytemple-files/pillow-13.patch           | 52 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/skytemple-files/pillow-13.patch

diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
index da4073032608..e8297da31e23 100644
--- a/pkgs/development/python-modules/skytemple-files/default.nix
+++ b/pkgs/development/python-modules/skytemple-files/default.nix
@@ -46,6 +46,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-s7r6wS7H19+is3CFr+dLaTiq0N/gaO/8IFknmr+OAJk=";
   };
 
+  patches = [
+    # Fix compatibility with Pillow 13, pending upstream inclusion:
+    # https://github.com/SkyTemple/skytemple-files/pull/593
+    ./pillow-13.patch
+  ];
+
   postPatch = ''
     substituteInPlace \
       skytemple_files/patch/arm_patcher.py \
diff --git a/pkgs/development/python-modules/skytemple-files/pillow-13.patch b/pkgs/development/python-modules/skytemple-files/pillow-13.patch
new file mode 100644
index 000000000000..159073d567aa
--- /dev/null
+++ b/pkgs/development/python-modules/skytemple-files/pillow-13.patch
@@ -0,0 +1,52 @@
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
