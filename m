From: "Andrew Miloradovsky" <miloradovsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fixed an issue with dashed line-styles in Gantt and Resource Usage views
Date: Fri, 09 Dec 2016 03:23:10 +0000
Message-ID: <21012.patch.e9ebbefc6a09@nixpkgs.nixlore.dev>
In-Reply-To: <21012@nixpkgs.nixlore.dev>
References: <21012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21012/commits/e9ebbefc6a09112665243eeb8520bd16867cd2d2
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to apparently a bug with some drawing primitives,
the background of the views was totally black -- unusable.
Solved by making the lines, intended to be dashed, solid.
Now at least the grid is shown properly -- diagrams are visible.
---
 pkgs/applications/office/planner/default.nix  |  5 ++-
 .../planner/planner-gantt-background.c.patch  | 22 +++++++++++++
 .../office/planner/planner-gantt-row.c.patch  | 31 +++++++++++++++++++
 3 files changed, 57 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/office/planner/planner-gantt-background.c.patch
 create mode 100644 pkgs/applications/office/planner/planner-gantt-row.c.patch

diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
index e7fd94500290..ead134f80fe8 100644
--- a/pkgs/applications/office/planner/default.nix
+++ b/pkgs/applications/office/planner/default.nix
@@ -35,6 +35,9 @@ in stdenv.mkDerivation {
     python
   ];
 
+  patches = [ ./planner-gantt-background.c.patch
+              ./planner-gantt-row.c.patch ];
+
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
@@ -42,6 +45,6 @@ in stdenv.mkDerivation {
     description = "Project management application for GNOME";
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = [ maintainers.rasendubi ];
+    maintainers = with maintainers; [ rasendubi amiloradovsky ];
   };
 }
diff --git a/pkgs/applications/office/planner/planner-gantt-background.c.patch b/pkgs/applications/office/planner/planner-gantt-background.c.patch
new file mode 100644
index 000000000000..8da5c3a14cd3
--- /dev/null
+++ b/pkgs/applications/office/planner/planner-gantt-background.c.patch
@@ -0,0 +1,22 @@
+diff --git a/src/planner-gantt-background.c b/src/planner-gantt-background.c
+index ed21de9..1fde7d9 100644
+--- a/src/planner-gantt-background.c
++++ b/src/planner-gantt-background.c
+@@ -390,7 +390,7 @@ gantt_background_realize (GnomeCanvasItem *item)
+ 	gdk_gc_set_foreground (priv->timeline_gc, &color);
+ 	gdk_gc_set_line_attributes (priv->timeline_gc,
+ 				    0,
+-				    GDK_LINE_ON_OFF_DASH,
++				    GDK_LINE_SOLID /*GDK_LINE_ON_OFF_DASH*/,
+ 				    GDK_CAP_BUTT,
+ 				    GDK_JOIN_MITER);
+ 
+@@ -399,7 +399,7 @@ gantt_background_realize (GnomeCanvasItem *item)
+ 	gdk_gc_set_foreground (priv->start_gc, &color);
+ 	gdk_gc_set_line_attributes (priv->start_gc,
+ 				    0,
+-				    GDK_LINE_ON_OFF_DASH,
++				    GDK_LINE_SOLID /*GDK_LINE_ON_OFF_DASH*/,
+ 				    GDK_CAP_BUTT,
+ 				    GDK_JOIN_MITER);
+ 
diff --git a/pkgs/applications/office/planner/planner-gantt-row.c.patch b/pkgs/applications/office/planner/planner-gantt-row.c.patch
new file mode 100644
index 000000000000..cad94a918f0f
--- /dev/null
+++ b/pkgs/applications/office/planner/planner-gantt-row.c.patch
@@ -0,0 +1,31 @@
+diff --git a/src/planner-gantt-row.c b/src/planner-gantt-row.c
+index a981d10..c881736 100644
+--- a/src/planner-gantt-row.c
++++ b/src/planner-gantt-row.c
+@@ -943,7 +943,7 @@ gantt_row_setup_frame_gc (PlannerGanttRow *row, gboolean highlight)
+ {
+ 	gdk_gc_set_line_attributes (row->priv->frame_gc,
+ 				    0,
+-				    highlight ? GDK_LINE_ON_OFF_DASH : GDK_LINE_SOLID,
++				    /*highlight ? GDK_LINE_ON_OFF_DASH :*/ GDK_LINE_SOLID,
+ 				    GDK_CAP_BUTT,
+ 				    GDK_JOIN_MITER);
+ }
+@@ -1789,7 +1789,7 @@ gantt_row_draw (GnomeCanvasItem *item,
+ 
+  				gdk_gc_set_line_attributes (priv->frame_gc,
+  								0,
+- 								GDK_LINE_ON_OFF_DASH,
++								GDK_LINE_SOLID /*GDK_LINE_ON_OFF_DASH*/,
+  								GDK_CAP_BUTT,
+  								GDK_JOIN_MITER);
+  				draw_cut_line (drawable, priv->frame_gc, cx1, cy1, cx2, cy1);
+@@ -1858,7 +1858,7 @@ gantt_row_draw (GnomeCanvasItem *item,
+ 
+ 				gdk_gc_set_line_attributes (priv->frame_gc,
+ 								0,
+-								GDK_LINE_ON_OFF_DASH,
++								GDK_LINE_SOLID /*GDK_LINE_ON_OFF_DASH*/,
+ 								GDK_CAP_BUTT,
+ 								GDK_JOIN_MITER);
+ 			}
