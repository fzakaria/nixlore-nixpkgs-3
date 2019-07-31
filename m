From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18.2.4 -> 18.2.9
Date: Wed, 31 Jul 2019 05:38:53 +0000
Message-ID: <65473.rc309045453@nixpkgs.nixlore.dev>
In-Reply-To: <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
References: <65473@nixpkgs.nixlore.dev> <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65473#discussion_r309045453
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -1,23 +1,23 @@
> [...]
> -, gtk2, glib
> +, gtk3, glib, gnome3, wrapGAppsHook, hicolor-icon-theme, gdk_pixbuf
>  , libXtst
>  , which
>  }:
>  
>  stdenv.mkDerivation rec {
>    name = "smartgithg-${version}";

```suggestion
  pname = "smartgithg";
```

when attributes `pname` and `version` are present they automatically create `name` like this.
