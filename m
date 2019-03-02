From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus-table needs gsettings
Date: Sat, 02 Mar 2019 01:03:58 +0000
Message-ID: <56621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56621
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Input methods based on `ibus-table` do not work as of 1a8c98fe5c6f425ea1ffc50c7a821e1d5dba51bf, at least on my machine as it is now. Upstream, I think the change comes from [this commit](https://github.com/mike-fabian/ibus-table/commit/f9195f877c5212fef0dfa446acb328c45ba5852b), which made `ibus-table` start using `gsettings`. Other IBus input methods still work (mozc, hangul, Anthy).

It feels as if this should have an easy solution amounting to “do what worked for other packages using `gsettings`”, but I can't work out what it is that they do that makes them work. It's also believable that `install-data-hook` from `Makefile.am` is not being run.

### Steps to reproduce

1) `$ ibus-daemon -rxv`
```

(ibus-dconf:2207): dconf-WARNING **: 00:44:04.045: unable to open named profile (ibus): using the null configuration.

(ibus-ui-gtk3:2208): IBUS-WARNING **: 00:44:04.070: panel.vala:308: If you launch KDE5 on xterm, export XDG_CURRENT_DESKTOP=KDE before launch KDE5.

(ibus-ui-gtk3:2208): IBUS-WARNING **: 00:44:04.140: ibus_bus_call_sync: org.freedesktop.DBus.Properties.Get: GDBus.Error:org.freedesktop.DBus.Error.Failed: No global engine.

(ibus-ui-gtk3:2208): Gdk-CRITICAL **: 00:44:04.213: gdk_window_thaw_toplevel_updates: assertion 'window->update_and_descendants_freeze_count > 0' failed
```
2) Switch to an `ibus-table`-base input method (example: `ipa-x-sampa` from `ibus-table-others`).

Then, the input method is not changed, and the rest of the output is:
```
(ibus-ui-gtk3:2208): IBUS-WARNING **: 00:44:35.000: ibus_bus_call_sync: org.freedesktop.IBus.SetGlobalEngine: GDBus.Error:org.freedesktop.DBus.Error.Failed: Set global engine failed: GDBus.Error:org.freedesktop.DBus.Error.Failed: Cannot find engine table:ipa-x-sampa

(ibus-ui-gtk3:2208): IBUS-WARNING **: 00:44:35.000: panel.vala:1064: Switch engine to table:ipa-x-sampa failed.
```

Alternatively:

1) `$ibus-setup`
2) Try to open the preferences for an `ibus-table`-based input method.

No preferences are shown. The following error message is printed.

```
(ibus-setup-table:3479): GLib-GIO-ERROR **: 00:51:41.715: Settings schema 'org.freedesktop.ibus.engine.table' is not installed
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.102, NixOS, 19.03.git.2a81ece (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - nixpkgs: `/home/james/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56621
