From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gparted unable to locate theme engine adwaita
Date: Fri, 15 Feb 2019 20:58:38 +0000
Message-ID: <55811.c464196927@nixpkgs.nixlore.dev>
In-Reply-To: <55811@nixpkgs.nixlore.dev>
References: <55811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55811#issuecomment-464196927
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have KDE5 enabled, your $HOME/.gtkrc-2.0 should look like this:

```
# Default GTK+ 2 config for NixOS KDE 5
include "/run/current-system/sw/share/themes/Breeze/gtk-2.0/gtkrc"
style "user-font"
{
  font_name="Sans Serif Regular"
}
widget_class "*" style "user-font"
gtk-font-name="Sans Serif Regular 10"
gtk-theme-name="Breeze"
gtk-icon-theme-name="breeze"
gtk-fallback-icon-theme="hicolor"
gtk-cursor-theme-name="breeze_cursors"
gtk-toolbar-style=GTK_TOOLBAR_ICONS
gtk-menu-images=1
gtk-button-images=1
```

This uses breeze which is the default them for KDE. Are you logged in to KDE as root? There could be some issues with doing that.
