From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xsession file generated for xmonad blocks on xmonad if the configuration is set
Date: Fri, 06 Mar 2020 07:43:27 +0000
Message-ID: <81873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81873
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The xsession file generated for xmonad + plasma5 blocks on xmonad. Which means only after xmonad quitted will startplasma5-x11 start to be called.

This is caused by the start section in [xmonad.nix](https://github.com/NixOS/nixpkgs/blob/release-20.03/nixos/modules/services/x11/window-managers/xmonad.nix#L86) which doesnt have an ampersand if the configuration is set in configuraiton.nix

generated xsession file (plasma5 + xmonad):
```
#! /nix/store/828g2nqfgivscv79xykkmgjk0znll08l-bash-4.4-p23/bin/bash

# Legacy session script used to construct .desktop files from
# `services.xserver.displayManager.session` entries. Called from
# `sessionWrapper`.

# Start the window manager.
/nix/store/7wfmvfsxms6piqnd36wyn7h5rfbm939n-xmonad
waitPID=$!


# Start the desktop manager.
# Set the default XDG_CONFIG_HOME if it is unset.
# Per the XDG Base Directory Specification:
# https://specifications.freedesktop.org/basedir-spec/latest
# 1. Never export this variable! If it is unset, then child processes are
# expected to set the default themselves.
# 2. Contaminate / if $HOME is unset; do not check if $HOME is set.
XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}

mkdir -p "${XDG_CONFIG_HOME}"

# Load PulseAudio module for routing support.
# See also: http://colin.guthr.ie/2009/10/so-how-does-the-kde-pulseaudio-support-work-anyway/
  /nix/store/q6ywcfxxg4j3gyycxk9kdn3vimaz0bpd-pulseaudio-13.0/bin/pactl load-module module-device-manager "do_routing=1"

# Set the default XDG_CONFIG_HOME if it is unset.
# Per the XDG Base Directory Specification:
# https://specifications.freedesktop.org/basedir-spec/latest
# 1. Never export this variable! If it is unset, then child processes are
# expected to set the default themselves.
# 2. Contaminate / if $HOME is unset; do not check if $HOME is set.
XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}


# The KDE icon cache is supposed to update itself automatically, but it uses
# the timestamp on the icon theme directory as a trigger. This doesn't work
# on NixOS because the timestamp never changes. As a workaround, delete the
# icon cache at login and session activation.
# See also: http://lists-archives.org/kde-devel/26175-what-when-will-icon-cache-refresh.html
rm -fv $HOME/.cache/icon-cache.kcache

# xdg-desktop-settings generates this empty file but
# it makes kbuildsyscoca5 fail silently. To fix this
# remove that menu if it exists.
rm -fv ${XDG_CONFIG_HOME}/menus/applications-merged/xdg-desktop-menu-dummy.menu

# Qt writes a weird ‘libraryPath’ line to
# ~/.config/Trolltech.conf that causes the KDE plugin
# paths of previous KDE invocations to be searched.
# Obviously using mismatching KDE libraries is potentially
# disastrous, so here we nuke references to the Nix store
# in Trolltech.conf.  A better solution would be to stop
# Qt from doing this wackiness in the first place.
trolltech_conf="${XDG_CONFIG_HOME}/Trolltech.conf"
if [ -e "$trolltech_conf" ]; then
    /nix/store/2kmapvyhr025v3cp3fdpnnz31q42knk7-gnused-4.8/bin/sed -i "$trolltech_conf" -e '/nix\\store\|nix\/store/ d'
fi

# Remove the kbuildsyscoca5 cache. It will be regenerated
# immediately after. This is necessary for kbuildsyscoca5 to
# recognize that software that has been removed.
rm -fv $HOME/.cache/ksycoca*

/nix/store/a6kilp7mxn1hwplz8flip2ia93ba011n-kservice-5.66.0-bin/bin/kbuildsycoca5


# Create default configurations if Plasma has never been started.
kdeglobals="${XDG_CONFIG_HOME}/kdeglobals"
if ! [ -f "$kdeglobals" ]
then
    kcminputrc="${XDG_CONFIG_HOME}/kcminputrc"
    if ! [ -f "$kcminputrc" ]
    then
        cat /nix/store/bp4nizn0arq680wlh8w2papzvawmwrhn-kcminputrc >"$kcminputrc"
    fi

    gtkrc2="$HOME/.gtkrc-2.0"
    if ! [ -f "$gtkrc2" ]
    then
        cat /nix/store/dvzibfmi5qc8yggjly1gzlbps9bzx9wf-gtkrc-2.0 >"$gtkrc2"
    fi

    gtk3_settings="${XDG_CONFIG_HOME}/gtk-3.0/settings.ini"
    if ! [ -f "$gtk3_settings" ]
    then
        mkdir -p "$(dirname "$gtk3_settings")"
        cat /nix/store/9lzd82h7sgcq2kp9sxa5z6qj2rfsygcb-settings.ini >"$gtk3_settings"
    fi
fi

exec "/nix/store/r4xl0zpfs9hfw2zx9h9yzm7jr2irjxsa-plasma-workspace-5.17.5/bin/startplasma-x11"




test -n "$waitPID" && wait "$waitPID"

/nix/store/4xn6z5k11ixb1sy278jn02bi40lh7aas-systemd-243.7/bin/systemctl --user stop graphical-session.target

exit 0
```
**To Reproduce**
Steps to reproduce the behavior:
1. enable xmonad
2. set the variable `services.xserver.windowManager.xmonad.config` in configuration.nix

**Expected behavior**
The xsession file generated should not block on xmonad.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.23, NixOS, 20.03beta441.08bcfe14ae2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(poscat): `"home-manager"`
 - channels(root): `"nixos-20.03beta441.08bcfe14ae2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.xserver.windowManager.xmonad
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81873
