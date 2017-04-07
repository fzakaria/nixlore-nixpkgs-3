From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for macos
Date: Fri, 07 Apr 2017 08:02:24 +0000
Message-ID: <24700.rc110336361@nixpkgs.nixlore.dev>
In-Reply-To: <24700.patch.da1d13bc0791@nixpkgs.nixlore.dev>
References: <24700@nixpkgs.nixlore.dev> <24700.patch.da1d13bc0791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24700#discussion_r110336361
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.14.nix b/pkgs/development/libraries/webkitgtk/2.14.nix
> @@ -37,24 +61,40 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = libintlOrEmpty ++ [
> +    gtk2 libwebp enchant libnotify gnutls pcre nettle libidn
>      libxml2 libsecret libxslt harfbuzz libpthreadstubs libtasn1 p11_kit
>      gst-plugins-base libxkbcommon epoxy at_spi2_core
>    ] ++ optional enableGeoLocation geoclue2
> -    ++ (with xlibs; [ libXdmcp libXt libXtst ]);
> +    ++ (with xlibs; [ libXdmcp libXt libXtst ])
> +    ++ (if stdenv.isDarwin then [ libedit readline mesa ] else [ wayland ]);

As above use `stdenv.lib.optionals` and make the platform explicit for `wayland`.
