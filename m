From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager_dmenu: init at unstable-2017-04-13
Date: Mon, 01 May 2017 09:13:30 +0000
Message-ID: <23321.rc114111236@nixpkgs.nixlore.dev>
In-Reply-To: <23321.rc114080575@nixpkgs.nixlore.dev>
References: <23321@nixpkgs.nixlore.dev> <23321.rc114080575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23321#discussion_r114111236
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager_dmenu/default.nix b/pkgs/tools/networking/networkmanager_dmenu/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, glib, fetchFromGitHub, networkmanager, python3Packages
> +, gobjectIntrospection, dmenu }:
> +
> +let inherit (python3Packages) python pygobject3;
> +in stdenv.mkDerivation rec {
> +  name = "networkmanager_dmenu-${version}";
> +  version = "unstable-2017-04-13";

Technically the other suggestion did not say whether `unstable` is a part of the version, it was just that it is desired in the resulting derivation name.
