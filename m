From: "Andrew Miloradovsky" <miloradovsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Better solution, via setting correct line width
Date: Fri, 09 Dec 2016 03:23:11 +0000
Message-ID: <21012.patch.760edc72585c@nixpkgs.nixlore.dev>
In-Reply-To: <21012@nixpkgs.nixlore.dev>
References: <21012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21012/commits/760edc72585cb6bf70d4c5f9fa4a18e6baceae0f
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../planner/planner-gantt-background.c.patch  | 40 ++++++++++++++-----
 .../office/planner/planner-gantt-row.c.patch  | 30 +++++++-------
 2 files changed, 45 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/office/planner/planner-gantt-background.c.patch b/pkgs/applications/office/planner/planner-gantt-background.c.patch
index 8da5c3a14cd3..3ed32fdaf939 100644
--- a/pkgs/applications/office/planner/planner-gantt-background.c.patch
+++ b/pkgs/applications/office/planner/planner-gantt-background.c.patch
@@ -1,22 +1,40 @@
 diff --git a/src/planner-gantt-background.c b/src/planner-gantt-background.c
-index ed21de9..1fde7d9 100644
+index ed21de9..9e3b4d8 100644
 --- a/src/planner-gantt-background.c
 +++ b/src/planner-gantt-background.c
-@@ -390,7 +390,7 @@ gantt_background_realize (GnomeCanvasItem *item)
+@@ -380,7 +380,7 @@ gantt_background_realize (GnomeCanvasItem *item)
+ 	priv->border_gc = gdk_gc_new (item->canvas->layout.bin_window);
+ 	gdk_gc_set_foreground (priv->border_gc, &color);
+ 	gdk_gc_set_line_attributes (priv->border_gc,
+-				    0,
++				    0, /* why 0? */
+ 				    GDK_LINE_SOLID,
+ 				    GDK_CAP_BUTT,
+ 				    GDK_JOIN_MITER);
+@@ -389,7 +389,7 @@ gantt_background_realize (GnomeCanvasItem *item)
+ 	priv->timeline_gc = gdk_gc_new (item->canvas->layout.bin_window);
  	gdk_gc_set_foreground (priv->timeline_gc, &color);
  	gdk_gc_set_line_attributes (priv->timeline_gc,
- 				    0,
--				    GDK_LINE_ON_OFF_DASH,
-+				    GDK_LINE_SOLID /*GDK_LINE_ON_OFF_DASH*/,
+-				    0,
++				    1,
+ 				    GDK_LINE_ON_OFF_DASH,
  				    GDK_CAP_BUTT,
  				    GDK_JOIN_MITER);
- 
-@@ -399,7 +399,7 @@ gantt_background_realize (GnomeCanvasItem *item)
+@@ -398,7 +398,7 @@ gantt_background_realize (GnomeCanvasItem *item)
+ 	priv->start_gc = gdk_gc_new (item->canvas->layout.bin_window);
  	gdk_gc_set_foreground (priv->start_gc, &color);
  	gdk_gc_set_line_attributes (priv->start_gc,
- 				    0,
--				    GDK_LINE_ON_OFF_DASH,
-+				    GDK_LINE_SOLID /*GDK_LINE_ON_OFF_DASH*/,
+-				    0,
++				    1,
+ 				    GDK_LINE_ON_OFF_DASH,
+ 				    GDK_CAP_BUTT,
+ 				    GDK_JOIN_MITER);
+@@ -407,7 +407,7 @@ gantt_background_realize (GnomeCanvasItem *item)
+ 	priv->guidelines_gc = gdk_gc_new (item->canvas->layout.bin_window);
+ 	gdk_gc_set_foreground (priv->guidelines_gc, &color);
+ 	gdk_gc_set_line_attributes (priv->guidelines_gc,
+-				    0,
++				    0, /* why 0? */
+ 				    GDK_LINE_SOLID,
  				    GDK_CAP_BUTT,
  				    GDK_JOIN_MITER);
- 
diff --git a/pkgs/applications/office/planner/planner-gantt-row.c.patch b/pkgs/applications/office/planner/planner-gantt-row.c.patch
index cad94a918f0f..8fd742156032 100644
--- a/pkgs/applications/office/planner/planner-gantt-row.c.patch
+++ b/pkgs/applications/office/planner/planner-gantt-row.c.patch
@@ -1,31 +1,33 @@
 diff --git a/src/planner-gantt-row.c b/src/planner-gantt-row.c
-index a981d10..c881736 100644
+index a981d10..888c2fb 100644
 --- a/src/planner-gantt-row.c
 +++ b/src/planner-gantt-row.c
-@@ -943,7 +943,7 @@ gantt_row_setup_frame_gc (PlannerGanttRow *row, gboolean highlight)
+@@ -942,7 +942,7 @@ static void
+ gantt_row_setup_frame_gc (PlannerGanttRow *row, gboolean highlight)
  {
  	gdk_gc_set_line_attributes (row->priv->frame_gc,
- 				    0,
--				    highlight ? GDK_LINE_ON_OFF_DASH : GDK_LINE_SOLID,
-+				    /*highlight ? GDK_LINE_ON_OFF_DASH :*/ GDK_LINE_SOLID,
+-				    0,
++				    1,
+ 				    highlight ? GDK_LINE_ON_OFF_DASH : GDK_LINE_SOLID,
  				    GDK_CAP_BUTT,
  				    GDK_JOIN_MITER);
- }
-@@ -1789,7 +1789,7 @@ gantt_row_draw (GnomeCanvasItem *item,
+@@ -1788,8 +1788,8 @@ gantt_row_draw (GnomeCanvasItem *item,
+  				gdk_gc_set_foreground (priv->frame_gc, &color);
  
   				gdk_gc_set_line_attributes (priv->frame_gc,
-  								0,
+- 								0,
 - 								GDK_LINE_ON_OFF_DASH,
-+								GDK_LINE_SOLID /*GDK_LINE_ON_OFF_DASH*/,
++								1,
++								GDK_LINE_ON_OFF_DASH,
   								GDK_CAP_BUTT,
   								GDK_JOIN_MITER);
   				draw_cut_line (drawable, priv->frame_gc, cx1, cy1, cx2, cy1);
-@@ -1858,7 +1858,7 @@ gantt_row_draw (GnomeCanvasItem *item,
+@@ -1857,7 +1857,7 @@ gantt_row_draw (GnomeCanvasItem *item,
+ 				gdk_gc_set_foreground (priv->frame_gc, &color);
  
  				gdk_gc_set_line_attributes (priv->frame_gc,
- 								0,
--								GDK_LINE_ON_OFF_DASH,
-+								GDK_LINE_SOLID /*GDK_LINE_ON_OFF_DASH*/,
+-								0,
++								1,
+ 								GDK_LINE_ON_OFF_DASH,
  								GDK_CAP_BUTT,
  								GDK_JOIN_MITER);
- 			}
