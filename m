From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mypaint:_1.2.1_=E2=86=92_2.0.0-beta.0?=
Date: Thu, 05 Mar 2020 11:45:31 +0000
Message-ID: <54677.c595188605@nixpkgs.nixlore.dev>
In-Reply-To: <54677@nixpkgs.nixlore.dev>
References: <54677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54677#issuecomment-595188605
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Something is going wrong with mypaint-2.0.0:
```sh
$  mypaint
INFO: mypaint: Installation layout: conventional POSIX-like structure with prefix '/nix/store/xwb4dp2s4fzmgxsz4946axgbv966n2z5-mypaint-2.0.0'
WARNING: gui.userconfig: Failed to load settings file: /home/sikmir/.config/mypaint/settings.json
WARNING: gui.userconfig: Failed to load settings: using defaults
INFO: gui.main: No locale setting found, using system locale
INFO: lib.i18n: POSIX: LANG='fi_FI.UTF-8'
INFO: lib.i18n: POSIX: LANGUAGE=None

(.mypaint-wrapped:8116): Gtk-WARNING **: 14:41:14.015: Could not find the icon 'org.mypaint.MyPaint'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases
ERROR: gui.application: Missing icon 'org.mypaint.MyPaint': check that mypaint icons have been installed into /nix/store/xwb4dp2s4fzmgxsz4946axgbv966n2z5-mypaint-2.0.0/share/icons
Traceback (most recent call last):
  File "/nix/store/xwb4dp2s4fzmgxsz4946axgbv966n2z5-mypaint-2.0.0/lib/mypaint/gui/application.py", line 133, in _init_icons
    icon_theme.load_icon(icon_name, 32, 0)
gi.repository.GLib.GError: gtk-icon-theme-error-quark: Kuvake 'org.mypaint.MyPaint' ei ole osana teemaa Adwaita (0)
ERROR: gui.application: Missing icon 'mypaint-brush-symbolic': check that librsvg is installed, and update loaders.cache
Traceback (most recent call last):
  File "/nix/store/xwb4dp2s4fzmgxsz4946axgbv966n2z5-mypaint-2.0.0/lib/mypaint/gui/application.py", line 133, in _init_icons
    icon_theme.load_icon(icon_name, 32, 0)
gi.repository.GLib.GError: gtk-icon-theme-error-quark: Kuvake 'mypaint-brush-symbolic' ei ole osana teemaa Adwaita (0)
CRITICAL: gui.application: Required icon(s) missing
ERROR: gui.application: Icon search path: ['/home/sikmir/.local/share/icons', '/home/sikmir/.icons', '/nix/store/xwb4dp2s4fzmgxsz4946axgbv966n2z5-mypaint-2.0.0/share/icons', '/nix/store/w6cqc17j0b9ibrnaa5zmfyy251r57hhm-gtk+3-3.24.14/share/gsettings-schemas/gtk+3-3.24.14/icons', '/nix/store/1xfwclrqkyxllnh8x549lj5ywn541kym-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0/icons', '/nix/store/1xfwclrqkyxllnh8x549lj5ywn541kym-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0/icons', '/nix/store/w6cqc17j0b9ibrnaa5zmfyy251r57hhm-gtk+3-3.24.14/share/gsettings-schemas/gtk+3-3.24.14/icons', '/home/sikmir/.nix-profile/share/icons', '/etc/profiles/per-user/sikmir/share/icons', '/nix/var/nix/profiles/default/share/icons', '/run/current-system/sw/share/icons', '/nix/store/xwb4dp2s4fzmgxsz4946axgbv966n2z5-mypaint-2.0.0/share/pixmaps', '/nix/store/w6cqc17j0b9ibrnaa5zmfyy251r57hhm-gtk+3-3.24.14/share/gsettings-schemas/gtk+3-3.24.14/pixmaps', '/nix/store/1xfwclrqkyxllnh8x549lj5ywn541kym-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0/pixmaps', '/nix/store/1xfwclrqkyxllnh8x549lj5ywn541kym-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0/pixmaps', '/nix/store/w6cqc17j0b9ibrnaa5zmfyy251r57hhm-gtk+3-3.24.14/share/gsettings-schemas/gtk+3-3.24.14/pixmaps', '/home/sikmir/.nix-profile/share/pixmaps', '/etc/profiles/per-user/sikmir/share/pixmaps', '/nix/var/nix/profiles/default/share/pixmaps', '/run/current-system/sw/share/pixmaps', '/nix/store/xwb4dp2s4fzmgxsz4946axgbv966n2z5-mypaint-2.0.0/share/icons']
ERROR: gui.application: MyPaint can't run sensibly without its icons; please check your installation. See https://github.com/mypaint/mypaint/wiki/FAQ-Missing-icons for possible solutions.
```

* [FAQ Missing icons](https://github.com/mypaint/mypaint/wiki/FAQ-Missing-icons)
