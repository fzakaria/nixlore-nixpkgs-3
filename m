From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Wed, 04 Sep 2019 20:27:03 +0000
Message-ID: <43150.c528071554@nixpkgs.nixlore.dev>
In-Reply-To: <43150@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-528071554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * `GTK Themes`
>       maybe not say it's no longer needed. I know for Pantheon their theme is needed or it's all broken, and they're still gtk apps.

:heavy_check_mark: Fixed.

>     * `Various plug-ins`
>       I think we have duplicated docs on gstreamer, this one https://github.com/NixOS/nixpkgs/blob/ac2eb3151df879602c58280d09e9c205fcff8534/doc/stdenv.xml#L2636
>        explaning the GST_PLUGIN_SYSTEM_PATH variable.

Hmm, should we move the whole setup hook section to stdenv? On the other hand, this locality is useful when reading the GNOME subchapter as a whole.

>     * `Icons`
>       Does gtk require adwaita-icon-theme, at least as a fallback on the system?
>       If so, we could say to install it.
> 

From my test with Nautilus with `adwaita-icon-theme` carved out of the expression, GTK will always use [`gtk-icon-theme-name`](https://developer.gnome.org/gtk3/unstable/GtkSettings.html#GtkSettings--gtk-icon-theme-name) setting and fallback to `hicolor` for missing icons (e.g. application icons). So with the setting being `elementary`, it will not touch Adwaita icon theme. We already mention that user needs to install the theme but these details are better suited to a “Creating a custom DE” in NixOS manual.
