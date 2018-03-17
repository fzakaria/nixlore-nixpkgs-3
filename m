From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stabber: init at 2016-11-09
Date: Sat, 17 Mar 2018 19:46:26 +0000
Message-ID: <36988.rc175268233@nixpkgs.nixlore.dev>
In-Reply-To: <36988.patch.6634049f220a@nixpkgs.nixlore.dev>
References: <36988@nixpkgs.nixlore.dev> <36988.patch.6634049f220a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36988#discussion_r175268233
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/stabber/default.nix b/pkgs/misc/stabber/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, glib, expat
> +, libmicrohttpd
> +}:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "stabber-${version}";

Could you please use the commit date as package version (instead of the commit ID)?
This is mainly to be able to sort packages by their versions.
https://nixos.org/nixpkgs/manual/#sec-package-naming
