From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Wed, 13 Nov 2019 00:56:59 +0000
Message-ID: <72074.rc345523153@nixpkgs.nixlore.dev>
In-Reply-To: <72074.rc345472380@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev> <72074.rc345472380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#discussion_r345523153
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
> @@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
>      ++ lib.optional (!stdenv.isDarwin) libvisual
>      ++ lib.optional enableAlsa alsaLib
>      ++ lib.optionals enableX11 [ libXv pango ]
> -    ++ lib.optional enableWayland wayland
> +    ++ lib.optionals enableWayland [ wayland wayland-protocols ]

Yeah, this looks like it should be fixed at some other point, although I cannot see at first glance what might be causing it.
