From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome 3 touchscreen issue: touch events crash Gnome session
Date: Sun, 21 May 2017 13:48:17 +0000
Message-ID: <25968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25968
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As stated in title, any touch event crashes the Gnome 3 session.
This is what comes up in `journalctl` (hostname has been removed from the output):

```
May 21 22:56:52 kernel: show_signal_msg: 537 callbacks suppressed
May 21 22:56:52 kernel: .gnome-shell-wr[1527]: segfault at 0 ip 00007fa98a5e72ad sp 00007fffdf9cfde0 error 4 in libcaribou.so.0.0.0[7fa98a5db000+1f000]
May 21 22:56:52 polkitd[938]: Unregistered Authentication Agent for unix-session:3 (system bus name :1.52, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (disconnected from bus)
May 21 22:56:52 gnome-session[1486]: gnome-session-binary[1486]: WARNING: Application 'org.gnome.Shell.desktop' killed by signal 11
May 21 22:56:52 gnome-session-binary[1486]: WARNING: Application 'org.gnome.Shell.desktop' killed by signal 11
May 21 22:56:53 dbus-daemon[1439]: Activating via systemd: service name='org.a11y.Bus' unit='at-spi-dbus-bus.service'
May 21 22:56:53 dbus-daemon[1439]: Activation via systemd failed for unit 'at-spi-dbus-bus.service': Unit at-spi-dbus-bus.service not found.
May 21 22:56:53 .gnome-shell-wr[2757]: Error retrieving accessibility bus address: org.freedesktop.systemd1.NoSuchUnit: Unit at-spi-dbus-bus.service not found.
May 21 22:56:53 org.gnome.Shell.desktop[2757]: current session already has an ibus-daemon.
May 21 22:56:53 dbus[817]: [system] Activating via systemd: service name='org.freedesktop.GeoClue2' unit='geoclue.service'
May 21 22:56:53 systemd[1]: Starting Location Lookup Service...
May 21 22:56:53 polkitd[938]: Registered Authentication Agent for unix-session:3 (system bus name :1.72 [/nix/store/jnzfqk4jd3xff1i3yzc6scdpj8ijijla-gnome-shell-3.22.0/bin/gnome-shell], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
May 21 22:56:53 geoclue[2774]: Failed to connect to avahi service: Daemon not running
May 21 22:56:53 dbus[817]: [system] Successfully activated service 'org.freedesktop.GeoClue2'
May 21 22:56:53 systemd[1]: Started Location Lookup Service.
May 21 22:56:53 dbus[817]: [system] Activating via systemd: service name='org.freedesktop.PackageKit' unit='packagekit.service'
May 21 22:56:53 systemd[1]: Starting PackageKit Daemon...
May 21 22:56:54 .gnome-shell-wr[2757]: JS LOG: No permission to trigger offline updates: Polkit.Error: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.freedesktop.packagekit.trigger-offline-update is not registered
May 21 22:56:54 PackageKit[2792]: daemon start
May 21 22:56:54 PackageKit[2792]: daemon quit
May 21 22:56:54 packagekitd[2792]: Failed to load the backend: opening module nix failed : /nix/store/1wk3345gg21760hjv0kdd5bc7sj89nmk-packagekit-1.1.3/lib/packagekit-backend/libpk_backend_nix.so: cannot open shared object file: No such file or directory
May 21 22:56:54 systemd[1]: Started PackageKit Daemon.
May 21 22:56:54 .gnome-shell-wr[2757]: Failed to load background 'file:////nix/store/xfylan3gbqljf4anixiayqbnq0kbjixm-gnome-control-center-3.22.0/share/gnome-control-center/pixmaps/noise-texture-light.png': Error opening file //nix/store/xfylan3gbqljf4anixiayqbnq0kbjixm-gnome-control-center-3.22.0/share/gnome-control-center/pixmaps/noise-texture-light.png: No such file or directory
May 21 22:56:54 .gnome-shell-wr[2757]: Failed to load background 'file:////nix/store/bbp2firvl4injy181hbk2pinvv3w86a9-gnome-control-center-3.22.0/share/gnome-control-center/pixmaps/noise-texture-light.png': Error opening file //nix/store/bbp2firvl4injy181hbk2pinvv3w86a9-gnome-control-center-3.22.0/share/gnome-control-center/pixmaps/noise-texture-light.png: No such file or directory
May 21 22:56:54 .gnome-shell-wr[2757]: JS ERROR: could not get remote objects for service org.gnome.SettingsDaemon.Smartcard path /org/gnome/SettingsDaemon/Smartcard: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.SettingsDaemon.Smartcard was not provided by any .service files
                                       _proxyInvoker/asyncCallback@resource:///org/gnome/gjs/modules/overrides/Gio.js:83
May 21 22:56:54 .gnome-shell-ca[1536]: e_cal_client_set_default_timezone: assertion 'zone != NULL' failed
May 21 22:56:54 .gnome-shell-ca[1536]: e_cal_client_set_default_timezone: assertion 'zone != NULL' failed
May 21 22:56:55 org.gnome.Shell.desktop[2757]: GNOME Shell started at Sun May 21 2017 22:56:54 GMT+1000 (AEST)
```

There seems to be more than one error there but the main one is the segfault in `libcaribou.so.0.0.0` which is the Gnome on-screen keyboard.

I've noticed this error on a Lenovo MIIX 700 tablet and an HP Pavilion 10 TouchSmart netbook. The output above is from the MIIX 700.

### Steps to reproduce

Just touch the screen once the Gnome session is up. On first touch the screen goes blank for a second or two and the session recovers. Second touch completely crashes the session and logs you out.

## Technical details

* System: (NixOS: `17.03.1160.f2c4af4e3b (Gorilla)`)
* Nix version: (`nix-env (Nix) 1.11.8`)
* Nixpkgs version: (`17.03.1160.f2c4af4e3b`)
* Sandboxing enabled: (`build-use-sandbox = true`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25968
