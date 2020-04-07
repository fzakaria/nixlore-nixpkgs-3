From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dia:_2017-06-22_=E2=86=92_2020-04-07?=
Date: Tue, 07 Apr 2020 23:00:36 +0000
Message-ID: <84555.rc405162886@nixpkgs.nixlore.dev>
In-Reply-To: <84555.rc405030958@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev> <84555.rc405030958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555#discussion_r405162886
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dia/default.nix b/pkgs/applications/graphics/dia/default.nix
> @@ -1,37 +1,69 @@
> [...]
> +    glib
> +    gtk2
> +    libxml2
> +    python2
> +    zlib
> +    cairo
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    gtk-mac-integration-gtk2

@jtojnar The build is now failing with
```
../app/interface.c:1060:34: error: use of undeclared identifier 'dia_app_icon'
        gdk_pixbuf_new_from_inline (-1, dia_app_icon, FALSE, NULL));
                                        ^
1 error generated.
```
After applying
```diff
diff --git a/app/interface.c b/app/interface.c
--- a/app/interface.c
+++ b/app/interface.c
@@ -1057,7 +1057,7 @@ _create_mac_integration (GtkWidget *menubar)
     gtk_widget_hide (menubar); /* not working, it's shown elsewhere */
     /* setup the dock icon */
     gtkosx_application_set_dock_icon_pixbuf (theOsxApp,
-       gdk_pixbuf_new_from_inline (-1, dia_app_icon, FALSE, NULL));
+       pixbuf_from_resource ("/org/gnome/Dia/icons/org.gnome.Dia.png"));
   }
   /* Don't quit without asking to save files first */
   g_signal_connect (theOsxApp, "NSApplicationBlockTermination",
```
I get it to compile and run. I now get a proper dia icon in the dock and system-wide menu works again. There is no improvement with rendering.
