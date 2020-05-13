From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add high-dpi module
Date: Wed, 13 May 2020 17:33:09 +0000
Message-ID: <87730.c628138312@nixpkgs.nixlore.dev>
In-Reply-To: <87730@nixpkgs.nixlore.dev>
References: <87730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87730#issuecomment-628138312
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because the X11 DPI setting is basically deprecated and the server just sets it to 96 no matter what, precisely because it wasn't a great solution for HiDPI. It can be useful as a hack for toolkits that don't support native HiDPI scaling, but those are increasingly rare these days, and it generally makes behaviour worse for the majority of applications using toolkits that do understand HiDPI.

If you're running without a desktop environment that manages the scaling settings for you, then your best bet is to set `QT_AUTO_SCREEN_SCALE_FACTOR`/`QT_SCREEN_SCALE_FACTORS`/`QT_SCALE_FACTOR`, `GDK_SCALE`, etc. and use various hacks for older toolkits (e.g. there are GTK+ 2 themes for HiDPI that just scale everything up by a fixed factor). The [ArchWiki page](https://wiki.archlinux.org/index.php/HiDPI) has a lot of good information, and it might be worthwhile to expose a twiddle to turn this stuff on to a fixed scaling factor for people who want simple single-output HiDPI support on X11 without a desktop environment, but it should probably not be the recommended HiDPI configuration or coupled to making console fonts readable at boot, since it'll make things worth for both the common cases and the cases that actually have the potential for best HiDPI support (GNOME, KDE, Wayland incl. sway, ...).

Edit: Sorry, missed your mention of Plasma... not finding any clear-cut information online, but I think it's worth twiddling with the `QT_*` variables to see if it gets things working for you.
