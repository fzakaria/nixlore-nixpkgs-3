From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: propagate glib and dbus
Date: Mon, 20 Jan 2020 18:48:18 +0000
Message-ID: <78120.rc368686557@nixpkgs.nixlore.dev>
In-Reply-To: <78120.patch.eea30a7722cc@nixpkgs.nixlore.dev>
References: <78120@nixpkgs.nixlore.dev> <78120.patch.eea30a7722cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78120#discussion_r368686557
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -30,7 +30,8 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [ meson ninja pkgconfig gobject-introspection makeWrapper ];
> -  buildInputs = [ dbus glib libX11 libXtst libXi ];
> +  buildInputs = [ libX11 libXtst libXi ];
> +  propagatedBuildInputs = [ dbus glib ];

```suggestion
  # In atspi-2.pc dbus-1 glib-2.0
  propagatedBuildInputs = [ dbus glib ];
```

I like to comment that so I can keep an eye on the pc files.
(really would like to figure out why we patch pkgconfig someday)
