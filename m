From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LightDM doesn't get global NixOS environment
Date: Mon, 09 Sep 2019 21:30:58 +0000
Message-ID: <68383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68383
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've noticed that we've wrapped lightdm-gtk-greeter in a ridiculous manner
* https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix#L21

and for elementary-greeter to even function properly I've had to do similar.
* https://github.com/worldofpeace/nixpkgs/commit/9291d18ac210848c443a71f8182565e4f91e1a6b

In particular, in elementary-greeter, it never has the proper theme applied etc.

I did some debugging on to what environment variables are set in the greeter session and what the contents of XDG_DATA_DIRS was with elementary-greeter:

Environment variables set
```
** Message: 21:11:56.153: Application.vala:55: XDG_CONFIG_HOME
** Message: 21:11:56.153: Application.vala:55: LANG
** Message: 21:11:56.153: Application.vala:55: GTK_DATA_PREFIX
** Message: 21:11:56.153: Application.vala:55: DISPLAY
** Message: 21:11:56.153: Application.vala:55: LIGHTDM_FROM_SERVER_FD
** Message: 21:11:56.153: Application.vala:55: NIX_GSETTINGS_OVERRIDES_DIR
** Message: 21:11:56.153: Application.vala:55: XDG_VTNR
** Message: 21:11:56.153: Application.vala:55: XDG_SESSION_ID
** Message: 21:11:56.153: Application.vala:55: XDG_GREETER_DATA_DIR
** Message: 21:11:56.153: Application.vala:55: USER
** Message: 21:11:56.153: Application.vala:55: TZDIR
** Message: 21:11:56.153: Application.vala:55: PWD
** Message: 21:11:56.153: Application.vala:55: NIX_PATH
** Message: 21:11:56.153: Application.vala:55: HOME
** Message: 21:11:56.153: Application.vala:55: XDG_SESSION_TYPE
** Message: 21:11:56.153: Application.vala:55: GTK_PATH
** Message: 21:11:56.153: Application.vala:55: XDG_DATA_DIRS
** Message: 21:11:56.153: Application.vala:55: GI_TYPELIB_PATH
** Message: 21:11:56.153: Application.vala:55: GIO_EXTRA_MODULES
** Message: 21:11:56.153: Application.vala:55: GDK_PIXBUF_MODULE_FILE
** Message: 21:11:56.154: Application.vala:55: SHELL
** Message: 21:11:56.154: Application.vala:55: XDG_SESSION_CLASS
** Message: 21:11:56.154: Application.vala:55: XCURSOR_THEME
** Message: 21:11:56.154: Application.vala:55: SHLVL
** Message: 21:11:56.154: Application.vala:55: XDG_SEAT
** Message: 21:11:56.154: Application.vala:55: LOCALE_ARCHIVE
** Message: 21:11:56.154: Application.vala:55: LOGNAME
** Message: 21:11:56.154: Application.vala:55: LIGHTDM_TO_SERVER_FD
** Message: 21:11:56.154: Application.vala:55: XDG_RUNTIME_DIR
** Message: 21:11:56.154: Application.vala:55: XAUTHORITY
** Message: 21:11:56.154: Application.vala:55: PATH
** Message: 21:11:56.154: Application.vala:55: GTK_EXE_PREFIX
** Message: 21:11:56.154: Application.vala:55: GST_PLUGIN_SYSTEM_PATH_1_0
** Message: 21:11:56.154: Application.vala:55: XCURSOR_PATH
** Message: 21:11:56.154: Application.vala:55: G_MESSAGES_DEBUG
```
XDG_DATA_DIRS
```
** Message: 21:11:56.152: Application.vala:50: /nix/store/dnnm9lv48kd10dm8870r1gy4kw7f70bf-elementary-greeter-unstable-2019-07-03/share
** Message: 21:11:56.152: Application.vala:50: /nix/store/fn0dmds7hkxmxszqfg4q71jqwdviw1yl-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
** Message: 21:11:56.153: Application.vala:50: /nix/store/bcd3q7l0yaimyq8vvlf0iyma5f0ccv0b-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
** Message: 21:11:56.153: Application.vala:50: /nix/store/cimrzkvfqlp2wiamlvmdrzf00v9qr5fj-elementary-settings-daemon-3.30.2/share/gsettings-schemas/elementary-settings-daemon-3.30.2
** Message: 21:11:56.153: Application.vala:50: /nix/store/5f8lpd3ix8nb36cnnk963wrjbva0jxxd-granite-5.2.3/share/gsettings-schemas/granite-5.2.3
** Message: 21:11:56.153: Application.vala:50: /nix/store/dxb2kw40q7yhxdp1v0x9sjkgfb4sln6h-mutter-3.28.4/share/gsettings-schemas/mutter-3.28.4
** Message: 21:11:56.153: Application.vala:50: /nix/store/fn0dmds7hkxmxszqfg4q71jqwdviw1yl-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
** Message: 21:11:56.153: Application.vala:50: /nix/store/bcd3q7l0yaimyq8vvlf0iyma5f0ccv0b-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0
** Message: 21:11:56.153: Application.vala:50: /nix/store/cimrzkvfqlp2wiamlvmdrzf00v9qr5fj-elementary-settings-daemon-3.30.2/share/gsettings-schemas/elementary-settings-daemon-3.30.2
** Message: 21:11:56.153: Application.vala:50: /nix/store/5f8lpd3ix8nb36cnnk963wrjbva0jxxd-granite-5.2.3/share/gsettings-schemas/granite-5.2.3
** Message: 21:11:56.153: Application.vala:50: /nix/store/dxb2kw40q7yhxdp1v0x9sjkgfb4sln6h-mutter-3.28.4/share/gsettings-schemas/mutter-3.28.4
** Message: 21:11:56.153: Application.vala:50: /nix/store/fn0dmds7hkxmxszqfg4q71jqwdviw1yl-gtk+3-3.24.10/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/kbrkq3licn8vz1f5981ff9lsldry3cbz-cups-2.2.11/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/f8a6g4km56xzm7gzcf6vgsxfcximgrsl-elementary-icon-theme-5.0.4/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/mn9yacr0fs2mxpya7jfbwiaazcask5ld-hicolor-icon-theme-0.17/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/5f8lpd3ix8nb36cnnk963wrjbva0jxxd-granite-5.2.3/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/f03bzbdzfrqhbih7byn66h3nhlwwz41k-wingpanel-2.2.5-with-indicators/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/fn0dmds7hkxmxszqfg4q71jqwdviw1yl-gtk+3-3.24.10/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/kbrkq3licn8vz1f5981ff9lsldry3cbz-cups-2.2.11/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/f8a6g4km56xzm7gzcf6vgsxfcximgrsl-elementary-icon-theme-5.0.4/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/mn9yacr0fs2mxpya7jfbwiaazcask5ld-hicolor-icon-theme-0.17/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/5f8lpd3ix8nb36cnnk963wrjbva0jxxd-granite-5.2.3/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/f03bzbdzfrqhbih7byn66h3nhlwwz41k-wingpanel-2.2.5-with-indicators/share
** Message: 21:11:56.153: Application.vala:50: /nix/store/z0anl88fs9sw7l95irqbl9ypqjcsxbjy-elementary-gsettings-desktop-schemas/share/gsettings-schemas/elementary-gsettings-desktop-schemas
```
Notice how we're missing entries that `set-environment` script would have added like
`/nix/var/nix/profiles/default/share:/run/current-system/sw/share`.

Off the top of my head this causes issues like
* not using the users theme
* not using the users icons
* never having the correct cursor theme
* NIX_GSETTINGS_OVERRIDES_DIR won't do anything (it's not there)

This most importantly causes https://github.com/elementary/greeter/issues/318 which I only realized when `wingpanel` was transparent if ran in a pure nix-shell.

**To Reproduce**
Steps to reproduce the behavior:
1. Patch your favorite lightdm greeter to spit out contents of XDG_DATA_DIRS and variables set
2. Notice the global environment isn't set
3. Experience a lot of side effects because of this

**Expected behavior**
Have the profiles environment variables in the greeter session.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68383
