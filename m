From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequeler: init at 0.5.3
Date: Sat, 24 Feb 2018 19:37:38 +0000
Message-ID: <35472.rc170430308@nixpkgs.nixlore.dev>
In-Reply-To: <35472.rc170424123@nixpkgs.nixlore.dev>
References: <35472@nixpkgs.nixlore.dev> <35472.rc170424123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35472#discussion_r170430308
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/libgda/default.nix b/pkgs/desktops/gnome-3/misc/libgda/default.nix
> @@ -11,16 +17,23 @@ stdenv.mkDerivation rec {
> [...]
> +
>    enableParallelBuilding = true;
>  
>    hardeningDisable = [ "format" ];
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ intltool itstool libxml2 gtk3 openssl ];
> +  buildInputs = with stdenv.lib; [ intltool itstool libxml2 gtk3 openssl ]

Moved.
