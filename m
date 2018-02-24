From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequeler: init at 0.5.3
Date: Sat, 24 Feb 2018 15:34:11 +0000
Message-ID: <35472.rc170424123@nixpkgs.nixlore.dev>
In-Reply-To: <35472.patch.6461f2302d21@nixpkgs.nixlore.dev>
References: <35472@nixpkgs.nixlore.dev> <35472.patch.6461f2302d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35472#discussion_r170424123
X-GitHub-Login: jtojnar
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

Actually, since you are touching this, could you move `intltool itstool libxml2` to `nativeBuildInputs`?
