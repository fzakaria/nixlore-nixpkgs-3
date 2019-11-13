From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Wed, 13 Nov 2019 23:09:25 +0000
Message-ID: <70690.rc346051744@nixpkgs.nixlore.dev>
In-Reply-To: <70690.patch.5b1920fd0672@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev> <70690.patch.5b1920fd0672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#discussion_r346051744
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/validate/default.nix b/pkgs/development/libraries/gstreamer/validate/default.nix
> @@ -21,19 +20,24 @@ stdenv.mkDerivation rec {
> [...]
> +    gst-plugins-base
>    ];
> +
> +  meta = {
> +    description = "Integration testing infrastructure for the GStreamer framework";
> +    homepage = "https://gstreamer.freedesktop.org";
> +    license = stdenv.lib.licenses.lgpl2Plus;
> +    platforms = stdenv.lib.platforms.unix;

`with stdenv.lib;`?
