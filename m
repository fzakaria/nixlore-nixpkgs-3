From: "paulgevers" <paulgevers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liferea 1.10.18 (downloaded 22-02-2016) fails to compile
Date: Mon, 22 Feb 2016 21:24:27 +0000
Message-ID: <13380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13380
X-GitHub-Login: paulgevers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Debian, I just downloaded 1.10.18, but it fails to build due to the relocation of the notifications. The patch below fixes the issue.

Description: the location of the notification.(c|h) files changed
Author: Paul Gevers elbrus@debian.org
# Index: liferea/src/notification/libnotify.c

--- liferea.orig/src/notification/libnotify.c
+++ liferea/src/notification/libnotify.c
@@ -40,7 +40,7 @@
 #include "ui/feed_list_view.h"
 #include "ui/ui_tray.h"

-#include "notification/notification.h"
+#include "notification.h"

 static gboolean supports_actions = FALSE;
 static gboolean supports_append  = FALSE;
# Index: liferea/po/POTFILES.in

--- liferea.orig/po/POTFILES.in
+++ liferea/po/POTFILES.in
@@ -185,8 +185,8 @@ src/fl_sources/theoldreader_source_feed.
 src/fl_sources/theoldreader_source_feed_list.c
 src/fl_sources/theoldreader_source_feed_list.h
 src/notification/libnotify.c
-src/notification/notification.c
-src/notification/notification.h
+src/notification.c
+src/notification.h
 src/webkit/webkit.c
 [type: gettext/glade]glade/auth.ui
 [type: gettext/glade]glade/google_source.ui

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13380
