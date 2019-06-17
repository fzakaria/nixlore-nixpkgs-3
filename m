From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.49.1_=E2=86=92_0.50.1?=
Date: Mon, 17 Jun 2019 20:26:15 +0000
Message-ID: <57767.c502837754@nixpkgs.nixlore.dev>
In-Reply-To: <57767@nixpkgs.nixlore.dev>
References: <57767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57767#issuecomment-502837754
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`json-glib`, `fwupd` and `python3.pkgs.pycairo` build fine with Meson 0.51.0 but `gnome3.gnome-settings-daemon` fails:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/xgzjz14giw3csxris742ngwdrcka179i-gnome-settings-daemon-3.32.0.tar.xz
source root is gnome-settings-daemon-3.32.0
setting SOURCE_DATE_EPOCH to timestamp 1552344230 of file gnome-settings-daemon-3.32.0/subprojects/gvc/tests-include/config.h
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/p1vcqqbbslwkq03vwx2hwpy9q24k4sgx-fix-paths.patch
patching file plugins/datetime/tz.h
patching file plugins/mouse/gsd-mouse-manager.c
applying patch /nix/store/yymfgyah966ay6a75qwnd8fqpyvmd5n2-global-backlight-helper.patch
patching file plugins/power/gsd-backlight.c
patching file plugins/power/org.gnome.settings-daemon.plugins.power.policy.in.in
patching script interpreter paths in gnome-settings-daemon/codegen.py
gnome-settings-daemon/codegen.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/bin/python3"
patching script interpreter paths in plugins/power/gsd-power-constants-update.pl
plugins/power/gsd-power-constants-update.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/39fa4mfb3lmrmh3m3k461vhjilhwc5vl-perl-5.28.2/bin/perl"
patching script interpreter paths in meson_post_install.py
meson_post_install.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/bin/python3"
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=release         --libdir=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0/lib --libexecdir=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0/libexec         --bindir=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0/bin --sbindir=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0/sbin         --includedir=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0/include         --mandir=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0/share/man --infodir=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0/share/info         --localedir=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0/share/locale         -Dauto_features=disabled         --prefix=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0 -Dudev_dir=/nix/store/izhkvdw6kpi7lvxpwz0kzwbzy87ncwbp-gnome-settings-daemon-3.32.0/lib/udev 
The Meson build system
Version: 0.51.0
Source dir: /build/gnome-settings-daemon-3.32.0
Build dir: /build/gnome-settings-daemon-3.32.0/build
Build type: native build
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
Project name: gnome-settings-daemon
Project version: 3.32.0
C compiler for the build machine: /nix/store/1ap5d85630s3ksal6xgkjnbglmbng3kg-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
C compiler for the host machine: /nix/store/1ap5d85630s3ksal6xgkjnbglmbng3kg-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
Build machine cpu family: x86_64
Build machine cpu: x86_64
meson.build:79: WARNING: Trying to compare values of different types (str, bool) using ==.
The result of this is undefined and will become a hard error in a future Meson release.
Found pkg-config: /nix/store/bvmnh4l0fqccp1f2ym1csf7269mf9bl6-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency glib-2.0 found: YES 2.60.2
Run-time dependency colord found: YES 1.4.4
Run-time dependency geocode-glib-1.0 found: YES 3.26.1
Run-time dependency gio-2.0 found: YES 2.60.2
Run-time dependency gio-unix-2.0 found: YES 2.60.2
Run-time dependency gnome-desktop-3.0 found: YES 3.32.2
Run-time dependency gsettings-desktop-schemas found: YES 3.32.0
Run-time dependency gtk+-3.0 found: YES 3.24.8
Run-time dependency gtk+-x11-3.0 found: YES 3.24.8
Run-time dependency gweather-3.0 found: YES 3.32.1
Run-time dependency lcms2 found: YES 2.9
Run-time dependency libcanberra-gtk3 found: YES 0.30
Run-time dependency libgeoclue-2.0 found: YES 2.5.3
Run-time dependency libnotify found: YES 0.7.8
Run-time dependency libpulse-mainloop-glib found: YES 12.2-rebootstrapped
Run-time dependency pango found: YES 1.43.0
Run-time dependency polkit-gobject-1 found: YES 0.116
Run-time dependency upower-glib found: YES 0.99.10
Run-time dependency x11 found: YES 1.6.7
Library m found: YES

|Executing subproject gvc method meson 
|
|DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
|Project name: gvc
|Project version: undefined
|C compiler for the build machine: /nix/store/1ap5d85630s3ksal6xgkjnbglmbng3kg-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
|C compiler for the host machine: /nix/store/1ap5d85630s3ksal6xgkjnbglmbng3kg-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
|Dependency gio-2.0 found: YES (cached)
|Run-time dependency gobject-2.0 found: YES 2.60.2
|Run-time dependency libpulse found: YES 12.2-rebootstrapped
|Dependency libpulse-mainloop-glib found: YES (cached)
|Run-time dependency alsa found: YES 1.1.9
|Configuring config.h using configuration
|Build targets in project: 2
|Subproject gvc finished.

Run-time dependency gudev-1.0 found: YES 232
Checking for function "timerfd_create" : YES 
Run-time dependency wayland-client found: YES 1.17.0
Run-time dependency gdk-wayland-3.0 found: YES 3.24.8
Run-time dependency libwacom found: YES 0.33
Run-time dependency nss found: YES 3.44.0
cups-config found: YES (/nix/store/v35q8m8na995l0vfizyksr8w4prdip6x-cups-2.2.11-dev/bin/cups-config) 2.2.11
Run-time dependency cups found: YES 2.2.11
Has header "linux/rfkill.h" : YES 
Run-time dependency libnm found: YES 1.18.0
Program codegen.py found: YES (/build/gnome-settings-daemon-3.32.0/gnome-settings-daemon/codegen.py)
WARNING: Project targetting '>= 0.44.0' but tried to use feature introduced in '0.50.0': install arg in configure_file
Configuring org.gnome.settings-daemon.peripherals.gschema.xml using configuration
Configuring org.gnome.settings-daemon.peripherals.wacom.gschema.xml using configuration
Configuring org.gnome.settings-daemon.plugins.gschema.xml using configuration
Configuring org.gnome.settings-daemon.plugins.color.gschema.xml using configuration
Configuring org.gnome.settings-daemon.plugins.housekeeping.gschema.xml using configuration
Configuring org.gnome.settings-daemon.plugins.media-keys.gschema.xml using configuration
Configuring org.gnome.settings-daemon.plugins.power.gschema.xml using configuration
Configuring org.gnome.settings-daemon.plugins.sharing.gschema.xml using configuration
Configuring org.gnome.settings-daemon.plugins.xsettings.gschema.xml using configuration
Program glib-compile-schemas found: YES (/nix/store/nx6bjfdbjb7mizammy9w4sy0ilmw2had-glib-2.60.2-dev/bin/glib-compile-schemas)
Found pkg-config: /nix/store/bvmnh4l0fqccp1f2ym1csf7269mf9bl6-pkg-config-0.29.2/bin/pkg-config (0.29.2)
WARNING: Could not detect glib version, assuming 2.54. You may get build errors if your glib is older.
Run-time dependency kbproto found: YES 1.0.7
Run-time dependency xi found: YES 1.7.9
Configuring org.gnome.SettingsDaemon.A11ySettings.desktop using configuration
Configuring org.gnome.SettingsDaemon.Clipboard.desktop using configuration
Configuring org.gnome.SettingsDaemon.Color.desktop using configuration
Configuring org.gnome.SettingsDaemon.Datetime.desktop using configuration
Configuring org.gnome.SettingsDaemon.Power.desktop using configuration
Run-time dependency xext found: YES 1.3.4
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency glib-2.0 found: NO (tried pkgconfig)

plugins/power/meson.build:22:0: ERROR: Dependency "glib-2.0" not found, tried pkgconfig

A full log can be found at /build/gnome-settings-daemon-3.32.0/build/meson-logs/meson-log.txt
```
