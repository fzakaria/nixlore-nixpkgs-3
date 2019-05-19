From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint: added a fork for Lenovo ThinkPad
Date: Sun, 19 May 2019 20:04:22 +0000
Message-ID: <61546.rc285395569@nixpkgs.nixlore.dev>
In-Reply-To: <61546.rc285363499@nixpkgs.nixlore.dev>
References: <61546@nixpkgs.nixlore.dev> <61546.rc285363499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61546#discussion_r285395569
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -1,16 +1,20 @@
> [...]
> -, libfprint, glib, dbus-glib, polkit, nss, pam, systemd }:
> +{ thinkpad ? false
> +, stdenv, fetchurl, pkgconfig, intltool, libfprint-thinkpad ? null
> +, libfprint ? null, glib, dbus-glib, polkit, nss, pam, systemd }:
>  
>  stdenv.mkDerivation rec {
> -  name = "fprintd-${version}";
> +  name = "fprintd-${version}" + stdenv.lib.optionalString thinkpad "-thinkpad";

fixed
