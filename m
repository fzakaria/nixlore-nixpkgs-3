From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance-gtk3 crashes under wayland: invalid cast from 'GdkWaylandDisplay' to 'GdkX11Display'
Date: Sun, 27 Sep 2020 19:44:26 +0000
Message-ID: <67697.c699679481@nixpkgs.nixlore.dev>
In-Reply-To: <67697@nixpkgs.nixlore.dev>
References: <67697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67697#issuecomment-699679481
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens @primeos I spent some time looking into this and it looks like the crash is occurring in libX11, specifically when calling `XInternAtom` in `check_lxsession`:
```c
static void check_lxsession()
{
    lxsession_atom = XInternAtom( GDK_DISPLAY_XDISPLAY(gdk_display_get_default()), "_LXSESSION", True );
    if( lxsession_atom != None )
    {
        XGrabServer( GDK_DISPLAY_XDISPLAY(gdk_display_get_default()) );
        if( XGetSelectionOwner( GDK_DISPLAY_XDISPLAY(gdk_display_get_default()), lxsession_atom ) )
        {
            app.use_lxsession = TRUE;
            lxsession_name = g_getenv("DESKTOP_SESSION");
        }
        XUngrabServer( GDK_DISPLAY_XDISPLAY(gdk_display_get_default()) );
    }

    /* Check Lxsession also with dbus */
    if (check_lxde_dbus())
    {
        app.use_lxsession = TRUE;
        lxsession_name = g_getenv("DESKTOP_SESSION");
    }

}
```
**Backtrace**:
```
#0  0x00007ffff6fab91c in XInternAtom () from /nix/store/5cgzrk1cyq1sr218xvjgw05z0jcyki92-libX11-1.6.8/lib/libX11.so.6
#1  0x0000000000406b1e in check_lxsession () at lxappearance.c:89
#2  0x000000000040701f in main (argc=<optimized out>, argv=<optimized out>) at lxappearance.c:643
```
`GDK_DISPLAY_XDISPLAY(gdk_display_get_default())` returns a valid pointer, so I assume there's something wrong in the implementation of XWayland that's causing libX11 to crash.

If I comment out `check_lxsession` in `main`, I'm able to run lxappearance without running into the SEGFAULT.
