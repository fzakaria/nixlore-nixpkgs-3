From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Tue, 12 Nov 2019 22:10:35 +0000
Message-ID: <72074.rc345472380@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#discussion_r345472380
X-GitHub-Login: Ericson2314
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

Is perhaps now needing wayland-protocols symptomatic of an underlying issue that we should fix instead?
