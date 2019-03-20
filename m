From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Wed, 20 Mar 2019 15:07:24 +0000
Message-ID: <30582.c474873671@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-474873671
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured as much.
strace seems to stop there unless I follow forks.
I noticed this in the log @fusion809 posted: `      3599:	/nix/store/62lc2nhyx92vw64mhgi1rj5im51hp84i-runescape-launcher-2.2.4/share/games/runescape-launcher/runescape: error: symbol lookup error: undefined symbol: gtk_widget_device_is_shadowed (fatal)
`

According to the GTK [docs](https://developer.gnome.org/gtk3/stable/GtkWidget.html#gtk-widget-device-is-shadowed), this feature is for 3.0+, unless I'm reading something wrong.
