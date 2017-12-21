From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Thu, 21 Dec 2017 08:47:29 +0000
Message-ID: <32924.rc158222598@nixpkgs.nixlore.dev>
In-Reply-To: <32924.rc158216284@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev> <32924.rc158216284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#discussion_r158222598
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
> @@ -1,38 +1,59 @@
> [...]
> -  hardeningDisable = [ "format" ];
> -
> -  pythonPath = with python3Packages; [ pyxdg ];
> +  nativeBuildInputs = [ pkgconfig autoreconfHook intltool itstool texinfo ];
> +
> +  propagatedBuildInputs = [ pyxdg ];
> +
> +  buildInputs = [ libtool glib dotconf libsndfile libao libpulseaudio alsaLib ]

Done
