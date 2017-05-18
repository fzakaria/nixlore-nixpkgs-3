From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Thu, 18 May 2017 17:36:31 +0000
Message-ID: <25892.c302485610@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-302485610
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to sum up what I found out:

There are three distinct sources of DPI information on Linux: fontconfig, Xresources (`Xft.dpi`) and Xrandr. Xrandr information is also exposed via `DisplayHeight`/`DisplayHeightMM`. Xresources may be screen-specific. `fontconfig` is a separate source which is normally used on per-font basis.

* GTK2 uses Xresources and falls back to `DisplayHeight` API. I read through the source code a bit and it seems that GTK2 is not only multi-monitor-aware but actually uses monitor settings for the monitor it considers its "main". I'm not yet sure if that's not just always the primary monitor; I'll experiment a bit later;
* GTK3 used to follow GTK2's route but recently stopped using `DisplayHeight` as per #25023;
* Qt 5 uses `Xft.dpi` and falls back to Xrandr (much like GTK2 but using a differnet API). They mention that they consider DPI forced when `Xft.dpi` is set. That seems reasonable to me;
* `libXft` also uses settings from `fontconfig` on per-font basis and if nothing is set uses just the same code GTK2 has to calculate DPI using `DisplayHeight` API;

There are many other places I haven't examined; for example setting DPI in `xfce4-appearance-settings` magically resizes fonts in all applications -- I'm not yet sure how that works (not via Xresources or Xrandr at least).

Also notice that [we already set](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L20) `Xft.dpi` from `fonts.fontconfig.dpi` value globally (for all screens).

Overall it seems to me that we should promote usage of Xrandr/Xresources with this:

1. Revert GTK 3 patch that stops usage of `DisplayHeight` API;
2. Explicitly mention that `services.xserver.dpi` is only for overriding invalid monitor DPI and encourage to add `Monitor` sections instead or use `xrandr -dpi`;
3. Discourage usage of `fonts.fontconfig.dpi` as a last resort option; one should set proper DPI per monitor instead.

cc @rbasso as one who may be knowledgeable about DPI -- maybe you have something to add/correct?
