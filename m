From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.43.0 -> 1.44.5
Date: Mon, 05 Aug 2019 20:51:05 +0000
Message-ID: <65670.c518394810@nixpkgs.nixlore.dev>
In-Reply-To: <65670@nixpkgs.nixlore.dev>
References: <65670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65670#issuecomment-518394810
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried applying the suggested fix
```patch
diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index 7738c9b1c09..c323f64b8ca 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -64,5 +64,11 @@
     broken = stdenv.isDarwin;
   };
 
-  patches = [ ./findlib.patch ];
+  patches = [
+    ./findlib.patch
+
+    # Pango 1.44 broke backwards compatibility
+    # https://lists.gnu.org/archive/html/bug-lilypond/2019-08/msg00005.html
+    ./pango-1.44.patch
+  ];
 }
--- /dev/null
+++ b/pkgs/misc/lilypond/pango-1.44.patch
@@ -0,0 +1,49 @@
+diff --git a/lily/pango-font.cc b/lily/pango-font.cc
+index e7b5489df5..a3cc701985 100644
+--- a/lily/pango-font.cc
++++ b/lily/pango-font.cc
+@@ -96,7 +96,7 @@
+ Pango_font::name_to_index (string nm) const
+ {
+   PangoFcFont *fcfont = PANGO_FC_FONT (pango_context_load_font (context_, pango_description_));
+-  FT_Face face = pango_fc_font_lock_face (fcfont);
++  FT_Face face = static_cast<FT_Face>(pango_fc_font_lock_face (fcfont));
+   char *nm_str = (char *) nm.c_str ();
+   if (FT_UInt idx = FT_Get_Name_Index (face, nm_str))
+     {
+@@ -135,7 +135,7 @@
+ Pango_font::get_unscaled_indexed_char_dimensions (size_t signed_idx) const
+ {
+   PangoFcFont *fcfont = PANGO_FC_FONT (pango_context_load_font (context_, pango_description_));
+-  FT_Face face = pango_fc_font_lock_face (fcfont);
++  FT_Face face = static_cast<FT_Face>(pango_fc_font_lock_face (fcfont));
+   Box b = ly_FT_get_unscaled_indexed_char_dimensions (face, signed_idx);
+   pango_fc_font_unlock_face (fcfont);
+   return b;
+@@ -160,7 +160,7 @@
+ Pango_font::get_glyph_outline_bbox (size_t signed_idx) const
+ {
+   PangoFcFont *fcfont = PANGO_FC_FONT (pango_context_load_font (context_, pango_description_));
+-  FT_Face face = pango_fc_font_lock_face (fcfont);
++  FT_Face face = static_cast<FT_Face>(pango_fc_font_lock_face (fcfont));
+   Box b = ly_FT_get_glyph_outline_bbox (face, signed_idx);
+   pango_fc_font_unlock_face (fcfont);
+   return b;
+@@ -170,7 +170,7 @@
+ Pango_font::get_glyph_outline (size_t signed_idx) const
+ {
+   PangoFcFont *fcfont = PANGO_FC_FONT (pango_context_load_font (context_, pango_description_));
+-  FT_Face face = pango_fc_font_lock_face (fcfont);
++  FT_Face face = static_cast<FT_Face>(pango_fc_font_lock_face (fcfont));
+   SCM s = ly_FT_get_glyph_outline (face, signed_idx);
+   pango_fc_font_unlock_face (fcfont);
+   return s;
+@@ -190,7 +190,7 @@
+   pango_glyph_string_extents (pgs, pa->font, &ink_rect, &logical_rect);
+ 
+   PangoFcFont *fcfont = PANGO_FC_FONT (pa->font);
+-  FT_Face ftface = pango_fc_font_lock_face (fcfont);
++  FT_Face ftface = static_cast<FT_Face>(pango_fc_font_lock_face (fcfont));
+ 
+   Box b (Interval (PANGO_LBEARING (logical_rect),
+                    PANGO_RBEARING (logical_rect)),

```
which still produced an issue:
```
pango-font.cc:203:28: error: invalid use of incomplete type 'PangoFcFont {aka struct _PangoFcFont}'
   FcPattern *fcpat = fcfont->font_pattern;
                            ^~
In file included from /nix/store/3iy35l30bh1l3kxqnbkwgqb9vjc91q74-pango-1.44.3-dev/include/pango-1.0/pango/pangoft2.h:32:0,
                 from pango-font.cc:24:

```
because Pango made the fontconfig data structures private: https://gitlab.gnome.org/GNOME/pango/commit/d21ea13a22b1cab8c9cb604aa3fcd2ca8073befd
