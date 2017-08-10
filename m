From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcmanfm: build with gtk3
Date: Thu, 10 Aug 2017 10:50:38 +0000
Message-ID: <28048.rc132422258@nixpkgs.nixlore.dev>
In-Reply-To: <28048.patch.8cd83cde5072@nixpkgs.nixlore.dev>
References: <28048@nixpkgs.nixlore.dev> <28048.patch.8cd83cde5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28048#discussion_r132422258
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pcmanfm/default.nix b/pkgs/applications/misc/pcmanfm/default.nix
> @@ -1,13 +1,21 @@
> -{ stdenv, fetchurl, glib, gtk2, intltool, libfm, libX11, pango, pkgconfig }:
> +{ stdenv, fetchurl, glib, intltool, libfm, libX11, pango, pkgconfig
> +, withGtk3 ? true, gtk2, gtk3 }:
>  
> +let
> +  libfm' = libfm.override { withGtk3 = withGtk3; };

I'd prefer using `inherit` as this sort of assignment is kind of awkward:

```nix
let
  libfm' = libfm.override {
    inherit withGtk3;
  };
in {}
```
