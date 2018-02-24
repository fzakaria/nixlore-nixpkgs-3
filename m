From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequeler: init at 0.5.3
Date: Sat, 24 Feb 2018 19:30:35 +0000
Message-ID: <35472.rc170430141@nixpkgs.nixlore.dev>
In-Reply-To: <35472.rc170424003@nixpkgs.nixlore.dev>
References: <35472@nixpkgs.nixlore.dev> <35472.rc170424003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35472#discussion_r170430141
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/libgda/default.nix b/pkgs/desktops/gnome-3/misc/libgda/default.nix
> @@ -11,16 +17,23 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> -  configureFlags = [
> -    "--enable-gi-system-install=no"
> +  NIX_CFLAGS_COMPILE = stdenv.lib.optionals mysqlSupport [

Nice, removed the cflags but it remained as optionals :+1:
