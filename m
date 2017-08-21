From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Mon, 21 Aug 2017 22:22:58 +0000
Message-ID: <28053.rc134345553@nixpkgs.nixlore.dev>
In-Reply-To: <28053.rc133574652@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.rc133574652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r134345553
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/core/evolution-data-server/default.nix b/pkgs/desktops/gnome-3/3.24/core/evolution-data-server/default.nix
> @@ -1,20 +1,25 @@
> [...]
> +, p11_kit, db, nspr, nss, libical, gperf, makeWrapper, valaSupport ? true,
> +vala_0_32, cmake, kerberos, openldap, webkitgtk, libaccounts-glib }:
>  
>  stdenv.mkDerivation rec {
>    inherit (import ./src.nix fetchurl) name src;
>  
>    buildInputs = with gnome3;
> -    [ pkgconfig glib python intltool libsoup libxml2 gtk gnome_online_accounts (stdenv.lib.getLib dconf)

Ah - re-added. Thanks.
