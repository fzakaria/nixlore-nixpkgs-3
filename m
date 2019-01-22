From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Tue, 22 Jan 2019 13:29:33 +0000
Message-ID: <54463.rc249778372@nixpkgs.nixlore.dev>
In-Reply-To: <54463.rc249772397@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev> <54463.rc249772397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r249778372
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

Well, `callPackage` _is_ supposed to use top-level _and_ `xorg` definitions. Maybe a few refactorings back, when `callPackage` was defined inside `all-packages.nix` and not `splice.nix`, it was a bit more evident…
