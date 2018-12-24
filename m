From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.0.5 -> 1.1.2
Date: Mon, 24 Dec 2018 20:00:35 +0000
Message-ID: <52754.rc243855845@nixpkgs.nixlore.dev>
In-Reply-To: <52754.patch.ac91818071a0@nixpkgs.nixlore.dev>
References: <52754@nixpkgs.nixlore.dev> <52754.patch.ac91818071a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52754#discussion_r243855845
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
> @@ -1,15 +1,15 @@
>  { stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, libxml2, xdg-desktop-portal, gtk3, glib }:
>  
>  let
> -  version = "1.0.2";
> +  version = "1.1.0";
>  in stdenv.mkDerivation rec {

The lockdown will require `gsettings-desktop-schemas`.

https://github.com/flatpak/xdg-desktop-portal-gtk/blob/14c62ab18b49e67324b9a75e3627b075c5a6067d/src/lockdown.c#L48

For an example how to do it see https://github.com/NixOS/nixpkgs/pull/42177/files#diff-81007e7b56315f92406c1cf3d7ee1d47R16
