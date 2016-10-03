From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot log in with GDM display manager to a (GNOME 3 session in a) new user account
Date: Mon, 03 Oct 2016 10:02:36 +0000
Message-ID: <19164.c251069815@nixpkgs.nixlore.dev>
In-Reply-To: <19164@nixpkgs.nixlore.dev>
References: <19164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19164#issuecomment-251069815
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to log in graphically as `test` again, and while the error screen was displayed, logged in as `test` on a console and ran

``` shell
journalctl -xb
```

I've got

```
Hint: You are currently not seeing messages from other users and the system.
      Users in groups 'adm', 'systemd-journal', 'wheel' can see all messages.
      Pass -q to turn off this notice.
```

to the `stderr` and the following output:

```
-- Logs begin at Sun 2016-10-02 17:14:11 CEST, end at Mon 2016-10-03 11:43:55 CEST. --
Oct 03 11:43:46 nixos systemd[1166]: Reached target Sockets.
Oct 03 11:43:46 nixos systemd[1166]: Reached target Timers.
Oct 03 11:43:46 nixos systemd[1166]: Reached target Paths.
Oct 03 11:43:46 nixos systemd[1166]: Reached target Basic System.
Oct 03 11:43:46 nixos systemd[1166]: Starting SSH Agent...
Oct 03 11:43:46 nixos systemd[1166]: Started SSH Agent.
Oct 03 11:43:46 nixos systemd[1166]: Reached target Default.
Oct 03 11:43:46 nixos systemd[1166]: Startup finished in 57ms.
Oct 03 11:43:47 nixos pulseaudio[1209]: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Oct 03 11:43:47 nixos pulseaudio[1209]: Failed to open module "module-x11-publish".
Oct 03 11:43:49 nixos org.a11y.Bus[1195]: Activating service name='org.a11y.atspi.Registry'
Oct 03 11:43:49 nixos org.a11y.Bus[1195]: Successfully activated service 'org.a11y.atspi.Registry'
Oct 03 11:43:49 nixos org.a11y.atspi.Registry[1230]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
Oct 03 11:43:49 nixos gnome-session[1221]: gnome-session-binary[1221]: WARNING: Could not parse desktop file evolution-alarm-notify.desktop or it references a not found TryExec binary
Oct 03 11:43:49 nixos gnome-session-binary[1221]: WARNING: Could not parse desktop file evolution-alarm-notify.desktop or it references a not found TryExec binary
Oct 03 11:43:49 nixos gnome-session[1221]: SSH_AUTH_SOCK=/run/user/1002/keyring/ssh
Oct 03 11:43:49 nixos gnome-session[1221]: SSH_AUTH_SOCK=/run/user/1002/keyring/ssh
Oct 03 11:43:49 nixos gnome-session[1221]: SSH_AUTH_SOCK=/run/user/1002/keyring/ssh
Oct 03 11:43:50 nixos gnome-session[1221]: (gnome-settings-daemon:1239): rfkill-plugin-WARNING **: Could not open RFKILL control device, please verify your installation
Oct 03 11:43:52 nixos gnome-session[1221]: (gnome-shell:1284): Gdk-ERROR **: The program 'gnome-shell' received an X Window System error.
Oct 03 11:43:52 nixos gnome-session[1221]: This probably reflects a bug in the program.
Oct 03 11:43:52 nixos gnome-session[1221]: The error was 'BadAccess (attempt to access private resource denied)'.
Oct 03 11:43:52 nixos gnome-session[1221]:   (Details: serial 249 error_code 10 request_code 2 (core protocol) minor_code 0)
Oct 03 11:43:52 nixos gnome-session[1221]:   (Note to programmers: normally, X errors are reported asynchronously;
Oct 03 11:43:52 nixos gnome-session[1221]:    that is, you will receive the error a while after causing it.
Oct 03 11:43:52 nixos gnome-session[1221]:    To debug your program, run it with the GDK_SYNCHRONIZE environment
Oct 03 11:43:52 nixos gnome-session[1221]:    variable to change this behavior. You can then get a meaningful
Oct 03 11:43:52 nixos gnome-session[1221]:    backtrace from your debugger if you break on the gdk_x_error() function.)
Oct 03 11:43:52 nixos gnome-session[1221]: gnome-session-binary[1221]: WARNING: Application 'gnome-shell.desktop' killed by signal 5
Oct 03 11:43:52 nixos gnome-session-binary[1221]: WARNING: Application 'gnome-shell.desktop' killed by signal 5
Oct 03 11:43:53 nixos gnome-session[1221]: (gnome-shell:1303): Gdk-ERROR **: The program 'gnome-shell' received an X Window System error.
Oct 03 11:43:53 nixos gnome-session[1221]: This probably reflects a bug in the program.
Oct 03 11:43:53 nixos gnome-session[1221]: The error was 'BadAccess (attempt to access private resource denied)'.
Oct 03 11:43:53 nixos gnome-session[1221]:   (Details: serial 249 error_code 10 request_code 2 (core protocol) minor_code 0)
Oct 03 11:43:53 nixos gnome-session[1221]:   (Note to programmers: normally, X errors are reported asynchronously;
Oct 03 11:43:53 nixos gnome-session[1221]:    that is, you will receive the error a while after causing it.
Oct 03 11:43:53 nixos gnome-session[1221]:    To debug your program, run it with the GDK_SYNCHRONIZE environment
Oct 03 11:43:53 nixos gnome-session[1221]:    variable to change this behavior. You can then get a meaningful
Oct 03 11:43:53 nixos gnome-session[1221]:    backtrace from your debugger if you break on the gdk_x_error() function.)
Oct 03 11:43:53 nixos gnome-session[1221]: gnome-session-binary[1221]: WARNING: Application 'gnome-shell.desktop' killed by signal 5
Oct 03 11:43:53 nixos gnome-session[1221]: gnome-session-binary[1221]: WARNING: App 'gnome-shell.desktop' respawning too quickly
Oct 03 11:43:53 nixos gnome-session-binary[1221]: WARNING: Application 'gnome-shell.desktop' killed by signal 5
Oct 03 11:43:53 nixos gnome-session-binary[1221]: WARNING: App 'gnome-shell.desktop' respawning too quickly
Oct 03 11:43:53 nixos gnome-session[1221]: (gnome-settings-daemon:1239): GLib-GIO-CRITICAL **: g_dbus_proxy_call_internal: assertion 'G_IS_DBUS_PROXY (proxy)' failed
Oct 03 11:43:53 nixos gnome-session-binary[1221]: Unrecoverable failure in required component gnome-shell.desktop
Oct 03 11:43:53 nixos gnome-session-binary[1221]: Entering running state
Oct 03 11:43:54 nixos gnome-session[1221]: (uint32 1,)
Oct 03 11:43:54 nixos gnome-session[1221]: (gnome-settings-daemon:1239): GLib-GIO-CRITICAL **: g_dbus_proxy_call_internal: assertion 'G_IS_DBUS_PROXY (proxy)' failed
Oct 03 11:43:55 nixos gnome-session[1221]: (tracker-miner-fs:1321): Tracker-WARNING **: Monitor backend:'GInotifyFileMonitor' is unknown, we have no limits in place because we don't know what we are dealing with!
Oct 03 11:43:55 nixos gnome-session[1221]: (tracker-miner-apps:1315): Tracker-WARNING **: Monitor backend:'GInotifyFileMonitor' is unknown, we have no limits in place because we don't know what we are dealing with!
Oct 03 11:43:55 nixos gnome-session[1221]: (tracker-miner-user-guides:1320): Tracker-WARNING **: Monitor backend:'GInotifyFileMonitor' is unknown, we have no limits in place because we don't know what we are dealing with!
```
