From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Wed, 13 Nov 2019 23:06:35 +0000
Message-ID: <70690.rc346050874@nixpkgs.nixlore.dev>
In-Reply-To: <70690.patch.7dff4003ba1a@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev> <70690.patch.7dff4003ba1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#discussion_r346050874
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
> @@ -12,36 +27,41 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    meta = {
> -    homepage = https://gstreamer.freedesktop.org;
> +    homepage = "https://gstreamer.freedesktop.org";
>      license = stdenv.lib.licenses.lgpl21Plus;
>      platforms = stdenv.lib.platforms.linux;
>      maintainers = with stdenv.lib.maintainers; [ tstrobel ];

Can we do `with stdenv.lib;`?
