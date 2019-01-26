From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3-x11: fix build
Date: Sat, 26 Jan 2019 12:12:41 +0000
Message-ID: <54615.c457826413@nixpkgs.nixlore.dev>
In-Reply-To: <54615@nixpkgs.nixlore.dev>
References: <54615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54615#issuecomment-457826413
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR upstream https://gitlab.gnome.org/GNOME/gtk/merge_requests/536

I also came up with a more proper fix but cannot really test it:
```patch
--- a/gdk/x11/gdkapplaunchcontext-x11.c
+++ b/gdk/x11/gdkapplaunchcontext-x11.c
@@ -26,10 +26,13 @@
 #include "gdkintl.h"
 #include "gdkprivate-x11.h"
 
-#include <glib.h>
-#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
+#if defined(HAVE_GIO_UNIX)
+if defined(__APPLE__)
+#include <gio/gosxappinfo.h>
+#else
 #include <gio/gdesktopappinfo.h>
 #endif
+#endif
 
 #include <string.h>
 #include <unistd.h>
@@ -354,13 +357,19 @@
   else
     workspace_str = NULL;
 
-#if defined(HAVE_GIO_UNIX) && !defined(__APPLE__)
+#if defined(HAVE_GIO_UNIX)
+#if defined(__APPLE__)
+  if (G_IS_OSX_APP_INFO (info))
+    application_id = g_osx_app_info_get_id (G_OSX_APP_INFO (info));
+  else
+    application_id = NULL;
+#else
   if (G_IS_DESKTOP_APP_INFO (info))
     application_id = g_desktop_app_info_get_filename (G_DESKTOP_APP_INFO (info));
   else
     application_id = NULL;
+#endif
 #else
-  application_id = NULL;
 #warning Please add support for creating AppInfo from id for your OS
 #endif
 
```
