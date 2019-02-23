From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gparted unable to locate theme engine adwaita
Date: Sat, 23 Feb 2019 06:32:42 +0000
Message-ID: <55811.c466622205@nixpkgs.nixlore.dev>
In-Reply-To: <55811@nixpkgs.nixlore.dev>
References: <55811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55811#issuecomment-466622205
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you have KDE5 enabled, your $HOME/.gtkrc-2.0 should look like this:
> 
> ```
> # Default GTK+ 2 config for NixOS KDE 5
> include "/run/current-system/sw/share/themes/Breeze/gtk-2.0/gtkrc"
> style "user-font"
> {
>   font_name="Sans Serif Regular"
> }
> widget_class "*" style "user-font"
> gtk-font-name="Sans Serif Regular 10"
> gtk-theme-name="Breeze"
> gtk-icon-theme-name="breeze"
> gtk-fallback-icon-theme="hicolor"
> gtk-cursor-theme-name="breeze_cursors"
> gtk-toolbar-style=GTK_TOOLBAR_ICONS
> gtk-menu-images=1
> gtk-button-images=1
> ```
> 
> This uses breeze which is the default them for KDE. Are you logged in to KDE as root? There could be some issues with doing that.

I'm not logged into KDE as root. I do not have a `.gtkrc-2.0` file. My expectations are probably too high. KDE can't even get their desktop functioning without obvious bugs.

update: I do have a `.gtkrc-2.0` file but it didn't show up for some reason when I typed `$HOME/` (tab) (tab) to show directory contents.

I realize now that the warning messages from running `gparted` are of little importance and show just how oblivious the app is of the existing settings in `.gtkrc-2.0`. They need to explain their warnings, for example, saying that it's using a different theme from a setting or something. I'm still confused now. If this settings file is expected by the app running via the GTK toolkit, then why the hell is it complaining about not finding a theme that it is explicitly instructed to ignore?
