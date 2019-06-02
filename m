From: "SimonAlling" <SimonAlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nheko (qt app) doesn't launch under Wayland
Date: Sun, 02 Jun 2019 14:29:35 +0000
Message-ID: <61467.c498036291@nixpkgs.nixlore.dev>
In-Reply-To: <61467@nixpkgs.nixlore.dev>
References: <61467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61467#issuecomment-498036291
X-GitHub-Login: SimonAlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `qt5.qtwayland` to `environment.systemPackages` seems to resolve the issue.
> 
> Can we make this easier/more intuitive for our Wayland users?

Didn't quite work for me with Mendeley Desktop, unfortunately. If I try to start Mendeley from Gnome by hitting the super key and then typing Mendeley, it does not start at all, and I see this in `journalctl`:

```
Jun 02 16:24:12 alling-laptop-linux .tracker-miner-[1369]: Couldn't properly parse desktop file 'file:///home/alling/.local/share/applications/mendeleydesktop.desktop': 'Desktop file doesn't contain type'
Jun 02 16:24:12 alling-laptop-linux mendeleydesktop.desktop[1120]: Error setting value: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
Jun 02 16:24:12 alling-laptop-linux mendeleydesktop.desktop[1120]: Error setting value: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
Jun 02 16:24:12 alling-laptop-linux .gnome-software[1378]: failed to rescan: Failed to parse /home/alling/.local/share/applications/mendeleydesktop.desktop file: cannot process file of type application/x-desktop
Jun 02 16:24:12 alling-laptop-linux mendeleydesktop.desktop[1120]: Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
Jun 02 16:24:12 alling-laptop-linux mendeleydesktop.desktop[1120]: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
Jun 02 16:24:12 alling-laptop-linux mendeleydesktop.desktop[1120]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

However, I can start it from the command line, albeit with error messages:

```
$ mendeleydesktop 
Error setting value: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
Error setting value: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
QFSFileEngine::open: No file name specified
```
