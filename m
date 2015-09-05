From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] evolution-data-server: Fix crash
Date: Sat, 05 Sep 2015 16:39:08 +0000
Message-ID: <9668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9668
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In journalctl, several hundred times:

```
Aug 28 08:33:44 nixos org.gnome.Shell.CalendarServer[913]: (.gnome-shell-calendar-server-wrapped:3103): ShellCalendarServer-CRITICAL **: create_client_for_source: assertion 'client == NULL' failed
Aug 28 08:33:42 nixos org.gnome.Shell.CalendarServer[913]: (.gnome-shell-calendar-server-wrapped:3103): ShellCalendarServer-WARNING **: The calendar backend for 'Tasks' has crashed.
Aug 28 08:33:42 nixos kernel: traps: .evolution-cale[3150] trap int3 ip:7f8e21e655b0 sp:7ffd0f1c8fa0 error:0
Aug 28 08:33:42 nixos org.gnome.evolution.dataserver.Calendar7[913]: (.evolution-calendar-factory-subprocess-wrapped:3150): GLib-GIO-ERROR **: Settings schema 'org.gnome.system.proxy' is not installed
```

Basically, gnome-shell starts .evolution-calendar-factory-subprocess-wrapped, it crashes due to lack of gsettings, gnome-shell sees it crashed, restarts it, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9668
base-commit: 02fc4551f5d1eeb657cddea4658eb4212518311c
