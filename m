From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for libgda on darwin
Date: Tue, 15 Oct 2019 20:39:48 +0000
Message-ID: <71200.rc335165735@nixpkgs.nixlore.dev>
In-Reply-To: <71200.patch.adc635f74e2d@nixpkgs.nixlore.dev>
References: <71200@nixpkgs.nixlore.dev> <71200.patch.adc635f74e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71200#discussion_r335165735
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
> @@ -47,6 +47,6 @@ assert postgresSupport -> postgresql != null;
>      homepage = https://www.gnome-db.org/;
>      license = [ licenses.lgpl2 licenses.gpl2 ];
>      maintainers = gnome3.maintainers;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

not `platforms.unix`?
