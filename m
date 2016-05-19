From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce4 logout not working
Date: Thu, 19 May 2016 20:24:28 +0000
Message-ID: <15474.c220441648@nixpkgs.nixlore.dev>
In-Reply-To: <15474@nixpkgs.nixlore.dev>
References: <15474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15474#issuecomment-220441648
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I even made that folder myself AND gave full crazy permissions to all and `~/.xsessions-errors` still says:

(xfce4-session:1765): xfce4-session-WARNING **: xfsm_manager_load_session: Something wrong with /home/z/.cache/sessions/xfce4-session-vbox1:0, Does it exist? Permissions issue?

I copy pasted it and `ls`-ed it, it does exist! no typos!

```
drwx------ 1 z users 22 May 19 00:06 thumbs-vbox1:0
drwxrwxrwx 1 z users  0 May 19 23:19 xfce4-session-vbox1:0
```

```
$ l /home/z/.cache/sessions/xfce4-session-vbox1:0 /home/ /home/z/ /home/z/.cache/
/home/:
total 16K
drwxr-xr-x 1 root root    2 May 18 22:57 .
drwxr-xr-x 1 root root  104 May 18 23:21 ..
drwxrwxrwx 1 z    users 668 May 19 23:23 z

/home/z/:
total 68K
drwxrwxrwx 1 z    users  668 May 19 23:23 .
drwxr-xr-x 1 root root     2 May 18 22:57 ..
-rw------- 1 z    users 4.0K May 19 23:23 .bash_history
drwxrwxrwx 1 z    users   64 May 19 23:23 .cache
drwxr-xr-x 1 z    users    0 May 19 23:23 .compose-cache
drwx------ 1 z    users   82 May 19 23:17 .config
drwx------ 1 z    users   22 May 18 23:59 .dbus
drwxr-xr-x 1 z    users    0 May 18 23:59 Desktop
-rw------- 1 z    users   16 May 18 23:22 .esd_auth
drwxr-xr-x 1 z    users   38 May 18 23:59 .gstreamer-0.10
-rw------- 1 z    users 3.1K May 19 23:23 .ICEauthority
-rw------- 1 z    users  144 May 19 10:41 .lesshst
drwxr-xr-x 1 z    users   10 May 18 23:59 .local
drwxr-xr-x 1 z    users   26 May 18 23:22 .nix-defexpr
lrwxrwxrwx 1 z    users   40 May 18 23:22 .nix-profile -> /nix/var/nix/profiles/per-user/z/profile
drwxr-xr-x 1 z    users   10 May 18 23:22 .task
-rw-r--r-- 1 z    users 2.2K May 18 23:22 .taskrc
-rw-r----- 1 z    users    5 May 19 23:23 .vboxclient-clipboard.pid
-rw-r----- 1 z    users    5 May 19 23:23 .vboxclient-display.pid
-rw-r----- 1 z    users    5 May 19 23:23 .vboxclient-draganddrop.pid
-rw-r----- 1 z    users    5 May 19 23:23 .vboxclient-seamless.pid
drwxr-xr-x 1 z    users   20 May 19 02:13 .vim
-rw------- 1 z    users  11K May 19 17:56 .viminfo
-rw------- 1 z    users   50 May 19 23:23 .Xauthority
-rw-r--r-- 1 z    users 1.3K May 19 23:23 .xfce4-session.verbose-log
-rw-r--r-- 1 z    users 1.3K May 19 23:20 .xfce4-session.verbose-log.last
-rw-r--r-- 1 z    users  549 May 19 23:23 .xsession-errors

/home/z/.cache/:
total 4.0K
drwxrwxrwx 1 z users  64 May 19 23:23 .
drwxrwxrwx 1 z users 668 May 19 23:23 ..
drwx------ 1 z users   8 May 19 23:23 mc
drwxrwxrwx 1 z users  70 May 19 23:19 sessions
-rw-r--r-- 1 z users  75 May 19 23:23 xfce4-notifyd-theme.rc

'/home/z/.cache/sessions/xfce4-session-vbox1:0':
total 0
drwxrwxrwx 1 z users  0 May 19 23:19 .
drwxrwxrwx 1 z users 70 May 19 23:19 ..
```

So yeah, I'm losing my mind :)

Even after a full `reboot`, same thing:

In `~/.xfce4-session.verbose-log`:

```
TRACE[xfsm-manager.c:303] xfsm_manager_set_state(): 
state is now XFSM_MANAGER_IDLE
TRACE[xfsm-manager.c:1130] xfsm_manager_save_yourself_global(): enteringTRACE[xfsm-manager.c:303] xfsm_manager_set_state(): 
state is now XFSM_MANAGER_CHECKPOINT
TRACE[xfsm-legacy.c:349] xfsm_legacy_perform_session_save(): window has no client leader or supports xspm, skipping
TRACE[xfsm-legacy.c:349] xfsm_legacy_perform_session_save(): window has no client leader or supports xspm, skipping
```

Full `~/.xsession-errors`:

```
Failure: Module initialization failed
()
xfce4-session: No GPG agent found

(xfce4-session:890): xfce4-session-WARNING **: xfsm_manager_load_session: Something wrong with /home/z/.cache/sessions/xfce4-session-vbox1:0, Does it exist? Permissions issue?

(xfsettingsd:916): xfsettingsd-WARNING **: Failed to get the _NET_NUMBER_OF_DESKTOPS property.

(xfwm4:899): xfwm4-WARNING **: Error opening /dev/dri/card0: No such file or directory

(xfce4-panel:903): Gtk-CRITICAL **: IA__gtk_widget_show: assertion 'GTK_IS_WIDGET (widget)' failed

(xfce4-panel:903): Gtk-CRITICAL **: IA__gtk_widget_show: assertion 'GTK_IS_WIDGET (widget)' failed

(xfce4-panel:903): Gtk-CRITICAL **: IA__gtk_widget_show: assertion 'GTK_IS_WIDGET (widget)' failed

(xfce4-panel:903): Gtk-CRITICAL **: IA__gtk_widget_show: assertion 'GTK_IS_WIDGET (widget)' failed

```

Meanwhile `mousepad` is spamming these while running:

```
(mousepad:1148): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:1148): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:1148): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:1148): GtkSourceView-CRITICAL **: gtk_source_style_scheme_manager_get_scheme: assertion 'scheme_id != NULL' failed

(mousepad:1148): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```
