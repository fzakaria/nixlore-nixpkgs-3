From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Sun, 07 Apr 2019 15:00:27 +0000
Message-ID: <59111.rc272838402@nixpkgs.nixlore.dev>
In-Reply-To: <59111.patch.6600f3a89b1b@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.patch.6600f3a89b1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r272838402
X-GitHub-Login: bricewge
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

I think you should use `appimageTools`, take a look at #54693.
