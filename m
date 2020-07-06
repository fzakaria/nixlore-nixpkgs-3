From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Mon, 06 Jul 2020 01:36:35 +0000
Message-ID: <22789.rc449946069@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r449946069
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libverto/default.nix b/pkgs/development/libraries/libverto/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, glib, libev, libevent, tevent, talloc }:
> +
> +let
> +  name = "libverto-${version}";
> +  version = "0.2.6";
> +in

You can replace this whole thing by just using `pname` below.
