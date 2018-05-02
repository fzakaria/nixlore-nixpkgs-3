From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm doesn't show a session chooser
Date: Wed, 02 May 2018 00:20:06 +0000
Message-ID: <34101.c385828447@nixpkgs.nixlore.dev>
In-Reply-To: <34101@nixpkgs.nixlore.dev>
References: <34101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34101#issuecomment-385828447
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the current GDM patch only fixes the code starting a session. GDM somehow starts GNOME Shell as a greeter, which uses libgdm to get list of the sessions. We need to add the following patch:

```patch
--- a/libgdm/gdm-sessions.c
+++ b/libgdm/gdm-sessions.c
@@ -217,6 +217,7 @@
 {
         int         i;
         const char *xorg_search_dirs[] = {
+                "/var/empty/",
                 "/etc/X11/sessions/",
                 DMCONFDIR "/Sessions/",
                 DATADIR "/gdm/BuiltInSessions/",
@@ -224,6 +225,10 @@
                 NULL
         };
 
+        if (g_getenv("GDM_SESSIONS_DIR") != NULL) {
+                xorg_search_dirs[0] = g_getenv("GDM_SESSIONS_DIR");
+        };
+
 #ifdef ENABLE_WAYLAND_SUPPORT
         const char *wayland_search_dirs[] = {
                 DATADIR "/wayland-sessions/",
```

That is not enough, though, since GDM does not seem to pass the `GDM_SESSIONS_DIR` variable to the greeter.
