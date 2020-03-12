From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gummi: 0.6.6 -> 0.8.1
Date: Thu, 12 Mar 2020 02:34:01 +0000
Message-ID: <82331.rc391371524@nixpkgs.nixlore.dev>
In-Reply-To: <82331.rc391354978@nixpkgs.nixlore.dev>
References: <82331@nixpkgs.nixlore.dev> <82331.rc391354978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82331#discussion_r391371524
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gummi/default.nix b/pkgs/applications/misc/gummi/default.nix
> @@ -1,37 +1,33 @@
> [...]
> -    pkgconfig intltool autoreconfHook makeWrapper wrapGAppsHook
> +    pkgconfig intltool autoreconfHook wrapGAppsHook
>    ];
>    buildInputs = [
> -    glib gnome2.gtksourceview pango gtk2-x11 gtkspell2 poppler
> -    gnome3.adwaita-icon-theme
> +    glib gtksourceview3 gtk3 gtkspell3 poppler
> +    texlive.bin.core

alright - can you add a comment like this?
```suggestion
    texlive.bin.core # needed for synctext
```

(I'd do myself and then merge, but seems edits have been disabled)
