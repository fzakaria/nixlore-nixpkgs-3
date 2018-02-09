From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix pinentry which broke due to upstream patch change
Date: Fri, 09 Feb 2018 22:20:28 +0000
Message-ID: <34780.c364586034@nixpkgs.nixlore.dev>
In-Reply-To: <34780@nixpkgs.nixlore.dev>
References: <34780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34780#issuecomment-364586034
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't look like anything meaningful. Annoying that so many things are affected by it:
```patch
--- old.patch	2018-02-09 17:18:08.000000000 -0500
+++ /nix/store/a45agg4g16j6y7yca4dk39k81bfiqafi-0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch	1969-12-31 19:00:01.000000000 -0500
@@ -1,6 +1,6 @@
 --- a/gtk+-2/pinentry-gtk-2.c
 +++ b/gtk+-2/pinentry-gtk-2.c
-@@ -166,7 +166,7 @@
+@@ -164,7 +164,7 @@
  grab_keyboard (GtkWidget *win, GdkEvent *event, gpointer data)
  {
    GdkGrabStatus err;
@@ -9,7 +9,7 @@
    (void)data;
  
    if (! pinentry->grab)
-@@ -175,7 +175,8 @@
+@@ -173,7 +173,8 @@
    do
      err = gdk_keyboard_grab (gtk_widget_get_window (win),
                               FALSE, gdk_event_get_time (event));
@@ -19,7 +19,7 @@
  
    if (err)
      {
-@@ -199,7 +200,7 @@
+@@ -197,7 +198,7 @@
  {
    GdkGrabStatus err;
    GdkCursor *cursor;
@@ -28,7 +28,7 @@
    (void)data;
  
    /* Change the cursor for the duration of the grab to indicate that
-@@ -221,7 +222,8 @@
+@@ -219,7 +220,8 @@
                              cursor,
                              gdk_event_get_time (event));
    while (tries++ < max_tries && (err == GDK_GRAB_NOT_VIEWABLE
```
