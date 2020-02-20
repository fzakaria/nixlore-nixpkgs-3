From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.gtk2hs packages: fix Darwin build
Date: Thu, 20 Feb 2020 18:34:18 +0000
Message-ID: <80422.rc382182125@nixpkgs.nixlore.dev>
In-Reply-To: <80422.rc381104982@nixpkgs.nixlore.dev>
References: <80422@nixpkgs.nixlore.dev> <80422.rc381104982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80422#discussion_r382182125
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1416,4 +1416,16 @@ self: super: {
> [...]
> +  glib = appendPatch super.glib ./patches/glib.patch;
> +  gio = appendPatch super.gio ./patches/gio.patch;
> +  pango = appendPatch super.pango ./patches/pango.patch;
> +  # In addition to the issue above, gtk in particular needs to be told on Darwin
> +  # that that the supplied gtk lib uses quartz not X11 (as recommended in
> +  # https://github.com/gtk2hs/gtk2hs/issues/249). This appendConfigureFlags part
> +  # should remain even after we can remove the v0.13.8.0-specific appendPatch.
> +  gtk = appendConfigureFlags (appendPatch super.gtk ./patches/gtk.patch)

Thanks for the guidance! I've pushed an update using fetchpatch (and re-tested on both Darwin and NixOS).

There is some commonality that could be factored out into a helper function (at which point one might make the patch darwin-specific) but I've erred on the side of keeping everything local. Unconditionally applying the patch is safe, and doesn't have a huge fan-out. But I'm not sure which is most idiomatic - opinions welcomed!
