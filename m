From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python gtk can't find icons
Date: Tue, 28 May 2019 05:34:19 +0000
Message-ID: <62140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62140
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Python with gtk can't find icons if I use non-standard icon theme.

cc @jtojnar

### Steps to reproduce

1. Install some WM and breeze-icons, don't install gnome3.adwaita-icon-theme or Gnome
2. Use lxappearance and qt5ct to choose breeze icon theme
3. `nix-shell -p gobjectIntrospection "[ libappindicator-gtk3 ]" "python3.withPackages (ps: with ps; [ pygobject3 ])" --run python3`
```python
Python 3.7.3 (default, Mar 25 2019, 20:59:09) 
[GCC 7.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import gi
>>> gi.require_version('Gtk', '3.0')
>>> from gi.repository.Gtk import IconTheme
>>> icon_theme = IconTheme.get_default()

(.:19879): Gtk-WARNING **: 08:28:24.200: Theme parsing error: gtk.css:68:35: The style property GtkButton:child-displacement-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(.:19879): Gtk-WARNING **: 08:28:24.200: Theme parsing error: gtk.css:69:35: The style property GtkButton:child-displacement-y is deprecated and shouldn't be used anymore. It will be removed in a future version

(.:19879): Gtk-WARNING **: 08:28:24.201: Theme parsing error: gtk.css:73:46: The style property GtkScrolledWindow:scrollbars-within-bevel is deprecated and shouldn't be used anymore. It will be removed in a future version
>>> list(filter(lambda x: x == "/run/current-system/sw/share/icons", icon_theme.get_search_path()))
['/run/current-system/sw/share/icons']
>>> list(filter(lambda x: x == "transmission" or x == "emacs", icon_theme.list_icons()))
['transmission', 'emacs']
>>> icon_theme.has_icon("emacs")
True
>>> icon_theme.has_icon("transmission")
False
>>> icon_theme.get_icon_sizes("emacs")
[-1]
>>> icon_theme.get_icon_sizes("transmission")
[]
>>> icon_theme.list_contexts()
/tmp/nix-shell-15152-0/rc: строка 1: 19879 Segmentation fault      python3
```
Though system has these icons
```bash
$ find /run/current-system/sw/share/icons -name "transmission*"
/run/current-system/sw/share/icons/hicolor/48x48/apps/transmission.png
/run/current-system/sw/share/icons/hicolor/16x16/apps/transmission.png
/run/current-system/sw/share/icons/hicolor/22x22/apps/transmission.png
/run/current-system/sw/share/icons/hicolor/scalable/apps/transmission.svg
/run/current-system/sw/share/icons/hicolor/256x256/apps/transmission.png
/run/current-system/sw/share/icons/hicolor/32x32/apps/transmission.png
/run/current-system/sw/share/icons/hicolor/24x24/apps/transmission.png
$ find /run/current-system/sw/share/icons -name "emacs*"
/run/current-system/sw/share/icons/hicolor/48x48/apps/emacs.png
/run/current-system/sw/share/icons/hicolor/16x16/apps/emacs.png
/run/current-system/sw/share/icons/hicolor/128x128/apps/emacs.png
/run/current-system/sw/share/icons/hicolor/scalable/mimetypes/emacs-document.svg
/run/current-system/sw/share/icons/hicolor/scalable/mimetypes/emacs-document23.svg
/run/current-system/sw/share/icons/hicolor/scalable/apps/emacs.svg
/run/current-system/sw/share/icons/hicolor/32x32/apps/emacs.png
/run/current-system/sw/share/icons/hicolor/24x24/apps/emacs.png
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62140
