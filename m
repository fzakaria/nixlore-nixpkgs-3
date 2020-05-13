From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add high-dpi module
Date: Wed, 13 May 2020 21:54:58 +0000
Message-ID: <87730.c628266165@nixpkgs.nixlore.dev>
In-Reply-To: <87730@nixpkgs.nixlore.dev>
References: <87730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87730#issuecomment-628266165
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think overriding X11/fontconfig default DPI is a good idea. Lots of things act awkwardly or break with dpi ≠ 96 and, e.g. sway and GNOME kind of expect X11/fontconfig settings to be unscaled for Wayland HiDPI. Similarly, hardcoding `GDK_SCALE`/`_JAVA_OPTIONS` is inappropriate as many people will want fractional or 3× scaling and in general you shouldn't set `GDK_SCALE` if you don't have to (it breaks per-monitor scaling factors among other things).

If they set a different scale by changing GDK_SCALE/_JAVA_OPTIONS it gets overriden, no? How to make it work without GDK_SCALE? `gsettings` does not work outside of gnome afaik. Does this mean, we have to enable the gnome-settings daemon to enable it?

> 
> The console font `latarcyrheb-sun32` is larger than `ter-u28n` (in fact it's the largest size the Linux console will support), and is already included in `kbd` (so avoids the `terminus_font` dependency). It's upscaled, though; I forget if Terminus ships with 16x32 fonts but `spleen` does.

I used this font because it does not conflict with our [nixos-generate-config](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-generate-config.pl#L501).
