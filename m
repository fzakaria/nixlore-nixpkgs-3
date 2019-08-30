From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: update for the Qt5 change (#65399)
Date: Fri, 30 Aug 2019 07:07:36 +0000
Message-ID: <67727.rc319381922@nixpkgs.nixlore.dev>
In-Reply-To: <67727.patch.3d5144a554b4@nixpkgs.nixlore.dev>
References: <67727@nixpkgs.nixlore.dev> <67727.patch.3d5144a554b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67727#discussion_r319381922
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, fetchFromGitHub, python3, python3Packages, zbar, secp256k1
> +{ stdenv, fetchurl, fetchFromGitHub, qt5, python3, python3Packages, zbar, secp256k1

Please don't import the `qt5` package set. Instead call the package with `libsForQt5.callPackage` and reference `wrapQtAppsHook` etc. directly.
