From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix removed aliases; fix OfBorg eval
Date: Sat, 02 Mar 2019 21:51:11 +0000
Message-ID: <56728.rc261843587@nixpkgs.nixlore.dev>
In-Reply-To: <56728.patch.cdc652ad45bc@nixpkgs.nixlore.dev>
References: <56728@nixpkgs.nixlore.dev> <56728.patch.cdc652ad45bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56728#discussion_r261843587
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -94966,7 +94966,7 @@ self: {
>         description = "Binding to the GtkSourceView library";
>         license = stdenv.lib.licenses.lgpl21;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -     }) {gtksourceview3 = pkgs.gnome3.gtksourceview;};
> +     }) {gtksourceview3 = pkgs.gtksourceview;};

```suggestion
     }) {gtksourceview3 = pkgs.gtksourceview3;};
```
