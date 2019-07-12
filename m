From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plata-theme: 0.8.3 -> 0.8.7
Date: Fri, 12 Jul 2019 15:09:23 +0000
Message-ID: <64186.rc303025794@nixpkgs.nixlore.dev>
In-Reply-To: <64186.patch.c8442c7f6a3f@nixpkgs.nixlore.dev>
References: <64186@nixpkgs.nixlore.dev> <64186.patch.c8442c7f6a3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64186#discussion_r303025794
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -, sassc, inkscape, libxml2, gnome2, gdk_pixbuf, librsvg, gtk-engine-murrine
> +, sassc, inkscape, libxml2, glib, gdk_pixbuf, librsvg, gtk-engine-murrine
>  , cinnamonSupport ? true
>  , gnomeFlashbackSupport ? true
>  , gnomeShellSupport ? true
>  , openboxSupport ? true
>  , xfceSupport ? true
> +, mateSupport ? true, gtk3 ? null, marco ? null

Is there any advantage in defaulting `gtk3` and `marco` to `null`? If there is none, then it may be better to remove that, simplifying the call to the derivation in `top-level/allPackages.nix`
