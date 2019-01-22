From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Tue, 22 Jan 2019 13:11:33 +0000
Message-ID: <54463.rc249772397@nixpkgs.nixlore.dev>
In-Reply-To: <54463.patch.34f6a9f123ff@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev> <54463.patch.34f6a9f123ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r249772397
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -6,6 +6,7 @@
>  , libsoup, libpulseaudio, libintl
>  , darwin, lame, mpg123, twolame
>  , gtkSupport ? false, gtk3 ? null
> +, xorg

as far as I remember, `xorg` entries are also searched automatically by `callPackage`, so you can ask for `libXfixes` and `libXdamage` directly.
