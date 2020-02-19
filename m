From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.gtk2hs packages: fix Darwin build
Date: Wed, 19 Feb 2020 12:41:27 +0000
Message-ID: <80422.rc381265616@nixpkgs.nixlore.dev>
In-Reply-To: <80422.rc381104982@nixpkgs.nixlore.dev>
References: <80422@nixpkgs.nixlore.dev> <80422.rc381104982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80422#discussion_r381265616
X-GitHub-Login: cdepillabout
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

> a canonical patch source yet

The canonical patch source would be your PR.  Look for examples of `fetchPatch` in nixpkgs to see how this is done.

Otherwise, you might be able to use the [`optP`](https://downloads.haskell.org/~ghc/latest/docs/html/users_guide/phases.html#ghc-flag--optP%20%E2%9F%A8option%E2%9F%A9) GHC flag.
