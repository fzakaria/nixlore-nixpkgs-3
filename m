From: "lavoiesl" <lavoiesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for libgda on darwin
Date: Tue, 15 Oct 2019 20:51:22 +0000
Message-ID: <71200.rc335171021@nixpkgs.nixlore.dev>
In-Reply-To: <71200.rc335165735@nixpkgs.nixlore.dev>
References: <71200@nixpkgs.nixlore.dev> <71200.rc335165735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71200#discussion_r335171021
X-GitHub-Login: lavoiesl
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

That includes things like freebsd. I’m ok changing it, but I don't have the means to test it
