From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 03:09:08 +0000
Message-ID: <38149.rc178446992@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.9ad4ca13c32b@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.9ad4ca13c32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178446992
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -27,12 +27,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkgconfig python ];
> +  patches = [ ./fix_pkgconfig_includedir.patch ];
> +
> +  nativeBuildInputs = [ pkgconfig python meson ninja ];

`gettext` is missing.
