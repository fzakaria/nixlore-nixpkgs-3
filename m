From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paprefs does not work
Date: Thu, 22 Nov 2018 23:21:09 +0000
Message-ID: <47947.c441132909@nixpkgs.nixlore.dev>
In-Reply-To: <47947@nixpkgs.nixlore.dev>
References: <47947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47947#issuecomment-441132909
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround by @knedlsepp only enables "papref" to unlock the simultaneous inputs. The multimedia menu does not change (greyed out).

Here is perhaps some interesting output when opening the settings panel, going into multimedia -> audio volume -> advanced :
```
$ LC_ALL=C systemsettings5 
QCoreApplication::arguments: Please instantiate the QApplication object first
org.kde.kcoreaddons: Error loading plugin "kcm_pulseaudio" "The shared library was not found." 
Plugin search paths are ("/home/userp/lib/qt-5.11/plugins", "/run/wrappers/lib/qt-5.11/plugins", "/home/userp/.nix-profile/lib/qt-5.11/plugins", "/nix/var/nix/profiles/default/lib/qt-5.11/plugins", "/run/current-system/sw/lib/qt-5.11/plugins", "/etc/profiles/per-user/userp/lib/qt-5.11/plugins", "/nix/store/5cjn62rjzwwhnpdlklj3pk4is10k7pjb-phonon-backend-gstreamer-qt4-4.9.0/lib/kde4/plugins", "/nix/store/jn99ng2nmwrjamhljywfxx72qsh3iv52-systemsettings-5.13.4-bin/bin") 
The environment variable QT_PLUGIN_PATH might be not correctly set
WARNING: Cannot find style "org.kde.desktop" - fallback: "/nix/store/4wx5hzkxyl79xnzrwcjvn1ax7gjyw697-system-path/lib/qt-5.11/qml/QtQuick/Controls/Styles/Desktop"
org.kde.plasma.pulseaudio: No object for name "alsa_output.pci-0000_03_02.0.analog-stereo.monitor"
GConf Error: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
GConf Error: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
GConf Error: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
```
