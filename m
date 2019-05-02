From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Thu, 02 May 2019 12:00:22 +0000
Message-ID: <59111.rc280387191@nixpkgs.nixlore.dev>
In-Reply-To: <59111.rc272838402@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.rc272838402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280387191
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/social/patchwork/default.nix b/pkgs/applications/social/patchwork/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, appimage-run, fetchurl, runtimeShell, gsettings-desktop-schemas, gtk3, gobject-introspection, wrapGAppsHook }:
> +
> +let
> +  version = "3.11.6";
> +in
> +
> +stdenv.mkDerivation rec {

@bricewge i've mirrored other examples so i don't think this is needed

https://github.com/NixOS/nixpkgs/pull/54693 my understanding of the conversation here is that `appimageTools` referenced in that PR is that it is for the build side, not the download and run side
