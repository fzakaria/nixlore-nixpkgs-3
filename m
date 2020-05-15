From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Fri, 15 May 2020 18:41:36 +0000
Message-ID: <87895.c629417339@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-629417339
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with a firefox session started like this:
`nix-shell '<nixpkgs>' -p firefox --pure --command 'env MOZ_ENABLE_WAYLAND=1 firefox'`
the following works from my usual environment
`xdg-open https://nixos.org`

with the same package started from my usual environment plus that variable, that fails

  env
```
ALACRITTY_LOG=/tmp/Alacritty-22696.log
COLORTERM=truecolor
DBUS_SESSION_BUS_ADDRESS=unix:abstract=/tmp/dbus-67smSI607J,guid=0049bbe944c04317e73e8b195ebda5ca
DESKTOP_SESSION=sway
DISPLAY=:1
EDITOR=vim
GDMSESSION=sway
GIO_EXTRA_MODULES=/nix/store/cc8pvf99h9hzr2cswk5nc9msni73mlxr-dconf-0.36.0-lib/lib/gio/modules
GTK_PATH=/home/evils/.nix-profile/lib/gtk-2.0:/home/evils/.nix-profile/lib/gtk-3.0:/etc/profiles/per-user/evils/lib/gtk-2.0:/etc/profiles/per-user/evils/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0
HOME=/home/evils
I3SOCK=/run/user/1000/sway-ipc.1000.2359.sock
INFOPATH=/home/evils/.nix-profile/info:/home/evils/.nix-profile/share/info:/etc/profiles/per-user/evils/info:/etc/profiles/per-user/evils/share/info:/nix/var/nix/profiles/default/info:/nix/var/nix/profiles/default/share/info:/run/current-system/sw/info:/run/current-system/sw/share/info
KDEDIRS=/home/evils/.nix-profile:/etc/profiles/per-user/evils:/nix/var/nix/profiles/default:/run/current-system/sw
LANG=en_US.UTF-8
LIBEXEC_PATH=/home/evils/.nix-profile/lib/libexec:/etc/profiles/per-user/evils/lib/libexec:/nix/var/nix/profiles/default/lib/libexec:/run/current-system/sw/lib/libexec
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
LOGNAME=evils
MOZ_PLUGIN_PATH=/home/evils/.nix-profile/lib/mozilla/plugins:/etc/profiles/per-user/evils/lib/mozilla/plugins:/nix/var/nix/profiles/default/lib/mozilla/plugins:/run/current-system/sw/lib/mozilla/plugins
NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix
NIX_DEBUG_INFO_DIRS=/run/current-system/sw/lib/debug
NIX_PATH=/home/evils/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
NIX_PROFILES=/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/evils /home/evils/.nix-profile
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/evils
NO_AT_BRIDGE=1
OLDPWD=/home/evils
PAGER=less -R
PATH=/nix/store/91pi7fp76531z8ciiqy2c24px56v96ms-swaybg-1.0/bin:/run/wrappers/bin:/home/evils/.nix-profile/bin:/etc/profiles/per-user/evils/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
PWD=/home/evils
QTWEBKIT_PLUGIN_PATH=/home/evils/.nix-profile/lib/mozilla/plugins/:/etc/profiles/per-user/evils/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
QT_PLUGIN_PATH=/home/evils/.nix-profile/lib/qt4/plugins:/home/evils/.nix-profile/lib/kde4/plugins:/etc/profiles/per-user/evils/lib/qt4/plugins:/etc/profiles/per-user/evils/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins
SHELL=/run/current-system/sw/bin/zsh
SHLVL=2
SSH_ASKPASS=/nix/store/h3anpb6fmbg8xg899sxpqini1xyh7gpq-x11-ssh-askpass-1.2.4.1/libexec/x11-ssh-askpass
STRIGI_PLUGIN_PATH=/home/evils/.nix-profile/lib/strigi/:/etc/profiles/per-user/evils/lib/strigi/:/nix/var/nix/profiles/default/lib/strigi/:/run/current-system/sw/lib/strigi/
SWAYSOCK=/run/user/1000/sway-ipc.1000.2359.sock
TERM=alacritty
TERMINFO_DIRS=/home/evils/.nix-profile/share/terminfo:/etc/profiles/per-user/evils/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
TZDIR=/etc/zoneinfo
USER=evils
WAYLAND_DISPLAY=wayland-0
XCURSOR_PATH=/home/evils/.icons:/home/evils/.local/share/icons:/home/evils/.nix-profile/share/icons:/home/evils/.nix-profile/share/pixmaps:/etc/profiles/per-user/evils/share/icons:/etc/profiles/per-user/evils/share/pixmaps:/nix/var/nix/profiles/default/share/icons:/nix/var/nix/profiles/default/share/pixmaps:/run/current-system/sw/share/icons:/run/current-system/sw/share/pixmaps
XCURSOR_SIZE=24
XDG_CONFIG_DIRS=/etc/xdg:/home/evils/.nix-profile/etc/xdg:/etc/profiles/per-user/evils/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
XDG_DATA_DIRS=/home/evils/.nix-profile/share:/etc/profiles/per-user/evils/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
XDG_GREETER_DATA_DIR=/var/lib/lightdm-data/evils
XDG_RUNTIME_DIR=/run/user/1000
XDG_SEAT=seat0
XDG_SEAT_PATH=/org/freedesktop/DisplayManager/Seat0
XDG_SESSION_CLASS=user
XDG_SESSION_DESKTOP=sway
XDG_SESSION_ID=2
XDG_SESSION_PATH=/org/freedesktop/DisplayManager/Session0
XDG_SESSION_TYPE=wayland
XDG_VTNR=8
_=/run/current-system/sw/bin/env
_SWAY_WRAPPER_ALREADY_EXECUTED=1
__ETC_PROFILE_DONE=1
__NIXOS_SET_ENVIRONMENT_DONE=1
GPG_TTY=/dev/pts/5
ZSH=/nix/store/2y5kdx29qqah78i193az5n3ba3l25b44-oh-my-zsh-2020-05-11/share/oh-my-zsh
LESS=-R
LC_CTYPE=en_US.UTF-8
LSCOLORS=Gxfxcxdxbxegedabagacad
LS_COLORS=
NIX_PAGER=cat
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE=fg=8
```
