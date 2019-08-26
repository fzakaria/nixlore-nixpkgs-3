From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow changing xdg-user-dirs with environment.etc
Date: Mon, 26 Aug 2019 20:38:21 +0000
Message-ID: <67389.c525022521@nixpkgs.nixlore.dev>
In-Reply-To: <67389@nixpkgs.nixlore.dev>
References: <67389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67389#issuecomment-525022521
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrdxp Could you run the following commands and compare output:
```ShellSession
$ nixos-option -I nixos-config=/etc/nixos/configuration.nix environment.profileRelativeEnvVars
Value:
{ GTK_PATH = [ "/lib/gtk-2.0" "/lib/gtk-3.0" ]; INFOPATH = [ "/info" "/share/info" ]; KDEDIRS = [ "" ]; LIBEXEC_PATH = [ "/lib/libexec" ]; MOZ_PLUGIN_PATH = [ "/lib/mozilla/plugins" ]; PATH = [ "/bin" ]; QTWEBKIT_PLUGIN_PATH = [ "/lib/mozilla/plugins/" ]; QT_PLUGIN_PATH = [ "/lib/qt4/plugins" "/lib/kde4/plugins" ]; STRIGI_PLUGIN_PATH = [ "/lib/strigi/" ]; TERMINFO_DIRS = [ "/share/terminfo" ]; XCURSOR_PATH = [ "/share/icons" ]; XDG_CONFIG_DIRS = [ "/etc/xdg" ]; XDG_DATA_DIRS = [ "/share" ]; }

Default:


Example:
{ MANPATH = <CODE>; PATH = <CODE>; }

Description:

"Attribute set of environment variable. Each attribute maps to a list\nof relative paths. Each relative path is appended to the each profile\nof <option>environment.profiles</option> to form the content of the\ncorresponding environment variable.\n"

Declared by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/shells-environment.nix"

Defined by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/programs/environment.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/terminfo.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/xdg/icons.nix"

$ nixos-option -I nixos-config=/etc/nixos/configuration.nix environment.variables
Value:
{ EDITOR = "nano"; GIO_EXTRA_MODULES = "/nix/store/zhg3wxraigg0641shcwjlylhalbly2f2-glib-networking-2.60.3/lib/gio/modules:/nix/store/18mwsrq6jibxxialf4gnc8rci8v8vry5-gvfs-1.40.2/lib/gio/modules:/nix/store/096bc8rx25hf08ra16xny5vkyli21958-dconf-0.32.0-lib/lib/gio/modules"; GNOME_SESSION_DEBUG = ""; GTK3_MODULES = "/nix/store/s394svl2s5hqwzgkh1dx238xinfa4fwl-plotinus-0.2.0/lib/libplotinus.so"; LANG = "en_US.UTF-8"; LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive"; NAUTILUS_EXTENSION_DIR = "/nix/store/qqp8a7pmf0xk5pbn93cfj5n7gkd55di2-system-path/lib/nautilus/extensions-3.0"; NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix"; NIX_DEBUG_INFO_DIRS = "/run/current-system/sw/lib/debug"; NIX_GSETTINGS_OVERRIDES_DIR = "/nix/store/aj6sb1k03div0xkysi1dlgjjvvz6iqfv-nixos-gsettings-desktop-schemas/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas"; NIX_PATH = "nixpkgs=/home/jtojnar/Projects/nixpkgs"; PAGER = "less -R"; SSH_ASKPASS = "/nix/store/g0z7jv97qz46y4nq2f9lkw70dfmc3s1b-x11-ssh-askpass-1.2.4.1/libexec/x11-ssh-askpass"; TZDIR = "/etc/zoneinfo"; XCURSOR_PATH = "$HOME/.icons"; XDG_CONFIG_DIRS = "/etc/xdg"; XDG_DATA_DIRS = "/nix/store/91r5ws722rq6kvn3hqqlwl323cmsgh2r-gnome-mimeapps/share:/nix/store/s394svl2s5hqwzgkh1dx238xinfa4fwl-plotinus-0.2.0/share/gsettings-schemas/plotinus-0.2.0"; XDG_DESKTOP_PORTAL_PATH = "/nix/store/jvl72xd955hlp6pr6yyrbxs34slaa490-xdg-desktop-portal-gtk-1.4.0/share/xdg-desktop-portal/portals"; }

Default:
{ }

Example:
{ EDITOR = "nvim"; VISUAL = "nvim"; }

Description:

"A set of environment variables used in the global environment.\nThese variables will be set on shell initialisation (e.g. in /etc/profile).\nThe value of each variable can be either a string or a list of\nstrings. The latter is concatenated, interspersed with colon\ncharacters.\n"

Declared by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/shells-environment.nix"

Defined by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome3.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/services/desktops/gnome3/glib-networking.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/services/desktops/gvfs.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/programs/ssh.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/programs/plotinus.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/programs/environment.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/programs/dconf.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/shells-environment.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/xdg/portal.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/debug-info.nix"

$ nixos-option -I nixos-config=/etc/nixos/configuration.nix environment.sessionVariables
Value:
{ LANG = "en_US.UTF-8"; LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive"; NIX_PATH = "nixpkgs=/home/jtojnar/Projects/nixpkgs"; TZDIR = "/etc/zoneinfo"; }

Default:
{ }

Example:


Description:

"A set of environment variables used in the global environment.\nThese variables will be set by PAM.\nThe value of each variable can be either a string or a list of\nstrings. The latter is concatenated, interspersed with colon\ncharacters.\n"

Declared by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/system-environment.nix"

Defined by:
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/services/misc/nix-daemon.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/hardware/opengl.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/networking.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/locale.nix"
  "/home/jtojnar/Projects/nixpkgs/nixos/modules/config/i18n.nix"

```
