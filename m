From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Wed, 31 Jul 2019 07:31:11 +0000
Message-ID: <65291.c516733095@nixpkgs.nixlore.dev>
In-Reply-To: <65291@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#issuecomment-516733095
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the errors I see in a vm

errors
##### These are in the x11 session.
```
Failed to get application states: GDBus.Error:org.freedesktop.portal.Error.Failed: Could not get window list: GDBus.Error:org.freedesktop.DBus.Error.AccessDenied: App introspection not allowed
```
```
 .xdg-desktop-po[976]: No skeleton to export
```
```
.xdg-desktop-po[976]: Failed to create file chooser proxy: Error calling StartServiceByName for org.freedesktop.impl.portal.desktop.gtk: Timeout was reached
```
##### These are in the wayland session
For some reason it stalls to start for a very long time.
Perhaps it's because a service timesout to start.
```
 .gsd-wacom-wrap[1214]: Settings portal not found: Error calling StartServiceByName for org.freedesktop.portal.Desktop: Timeout was reached
```
```
 .gnome-shell-wr[1079]: AT-SPI: Could not obtain desktop path or name
```
```
 .evolution-sour[1113]: Unable to connect to the GNOME Online Accounts service: Error calling StartServiceByName for org.gnome.OnlineAccounts: Timeout was reached
```
Probably a prime suspect
```
systemd[715]: xdg-permission-store.service: Main process exited, code=killed, status=15/TERM
```
```
systemd-logind[622]: Session c1 logged out. Waiting for processes to exit.
at-spi-bus-launcher[839]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":1024"
at-spi-bus-launcher[839]:       after 21 requests (21 known processed) with 0 events remaining.
.gsd-clipboard-[879]: gsd-clipboard: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
 .gsd-media-keys[897]: gsd-media-keys: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
 .gsd-color-wrap[886]: gsd-color: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
.gsd-power-wrap[883]: gsd-power: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
.gsd-keyboard-w[889]: gsd-keyboard: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
.gsd-xsettings-[880]: gsd-xsettings: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
.gnome-shell-wr[826]: Connection to xwayland lost
polkitd[671]: Unregistered Authentication Agent for unix-session:c1 (system bus name :1.31, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UT>
systemd[1]: session-c1.scope: Succeeded.
```
Too many more, what a headache :smile:
