From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/45] GNOME 3.16
Date: Mon, 13 Apr 2015 09:07:39 +0000
Message-ID: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not yet ready to merge:
- [x] Test whether NM 1.0 still has the issue with many vbox interfaces on real hardware
- [x] NM 1.0 has been packaged stupidly, plugins won't work. The problem is the dependency cycle between the applet and the plugins. Easiest way to solve: create an applet wrapper with plugins. EDIT: turns out this shouldn't be needed, because the etc files refer to the plugin packages themselves. The nixos setup should be enough.
- [x] NM 1.0 must be tested with other desktops. If it doesn't work, I won't hesitate to add an `nmPackages`. That's however not easy, because nowadays many apps depend on NM libs even indirectly, e.g. webkitgtk.
- [ ] GDM 3.16 is a different beast, so we're now using GDM 3.14. I've put some files under 3.16-wip for people wanting to make it work.
- [x] gnome-music needs libmediaart typelib
- [ ] If the user waits too much to login in GDM, it seems the screen lock is broken and it's unable to restore the login window.
- [x] Let `gnome3.icon-themes` be a single derivation instead of a list. Also add gnome_icon_theme fallback to gnome 3.16.
- [ ] Allow the user to override the gdm config, so that we can support auto-login and add a nixos test.
- [x] Some icons like gnome-photos and gnome-documents are not showing up.
- [ ] openssh UI agent shows instead of gnome-keyring/seahorse.
- [x] Eventually update to 3.16.1
- [ ] Eventually add support for bluetooth. Partially done, gnome doesn't find any adapter.
- [ ] Eventually add support for colord
- [x] Haven't compiled empathy, yelp, evolution, bijiben because they need webkit 2.4. Done, compiled.
- [x] Fix tracker typelib to point to full nix store path of the .so and remove LD_LIBRARY_PATH from gnome-music
- [x] Remove LD_LIBRARY_PATH from gnome-documents
- [x] Evolution window doesn't move.
- [x] Before merging: remove possible testing stuff.

Various warnings in the journal:

**Tracker miner warnings**
```
machine# [   35.991244] gnome-session[1529]: (.tracker-miner-apps-wrapped:1718): Tracker-WARNIN
G **: File 'file:///run/current-system/sw/share/desktop-directories/X-GNOME-SystemSettings.dire
ctory' has been reenqueued more than 2 times. It will not be indexed.
machine# [   35.994815] gnome-session[1529]: (.tracker-miner-apps-wrapped:1718): Tracker-WARNIN
G **: Couldn't properly parse desktop file 'file:///run/current-system/sw/share/desktop-directo
ries': 'Couldn't load desktop file:'/run/current-system/sw/share/desktop-directories''
...
```
**Missing users**
```
machine# [    5.869526] dbus-daemon[1211]: Unknown username "pulse" in message bus configuration file
machine# [    5.873343] dbus-daemon[1211]: Unknown username "nm-openconnect" in message bus configuration file
```
**gnome-shell calendar**
```
machine# [   59.805873] org.gnome.Shell.CalendarServer[1572]: (.gnome-shell-calendar-server-wra
pped:1697): libecal-CRITICAL **: e_cal_client_set_default_timezone: assertion 'zone != NULL' fa
iled
```
**gnome-calculator shell search provider**
``` pkgs/desktops/gnome-3/3.16/apps/gnome-documents/default.nix
org.gnome.Calculator.SearchProvider[1483]: Error: ErrorCode.UNKNOWN_VARIABLE
```
But it works anyway in the activities.

**GDM pam_systemd uses consolekit???**
```
Apr 17 07:39:23 nixos gdm-session-worker[1279]: <5>GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ConsoleKit was not provided by any .service files
Apr 17 07:39:23 nixos gdm-session-worker[1279]: <3>GLib: g_variant_new_string: assertion 'string != NULL' failed
Apr 17 07:39:23 nixos gdm-launch-environment][1279]: pam_systemd(gdm-launch-environment:session): Failed to create session: No seat '/org/freedesktop/ConsoleKit/Seat1' known
```
**When locking the screen**
```
Apr 17 07:51:29 nixos org.gnome.Shell.CalendarServer[1654]: (.gnome-shell-calendar-server-wrapped:1724): libecal-CRITICAL **: e_cal_client_set_default_timezone: assertion 'zone != NULL' failed
Apr 17 07:51:29 nixos org.gnome.Shell.CalendarServer[1654]: (.gnome-shell-calendar-server-wrapped:1724): libecal-CRITICAL **: e_cal_client_set_default_timezone: assertion 'zone != NULL' failed
Apr 17 07:51:28 nixos gdm-password][2009]: gkr-pam: no password is available for user
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7357
base-commit: d8cd5d34aeae52487f304844b2f46cdb87c942c1
