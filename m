From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deepin: use qt5.mkDerivation where needed, cleanup wrappers
Date: Mon, 22 Jul 2019 13:37:22 +0000
Message-ID: <65248.rc305848512@nixpkgs.nixlore.dev>
In-Reply-To: <65248.patch.735199a2104b@nixpkgs.nixlore.dev>
References: <65248@nixpkgs.nixlore.dev> <65248.patch.735199a2104b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65248#discussion_r305848512
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-calendar/default.nix b/pkgs/desktops/deepin/dde-calendar/default.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, fetchFromGitHub, pkgconfig, cmake, qttools,
> +{ stdenv, mkDerivation, fetchFromGitHub, pkgconfig, cmake, qttools,

maybe I'm a bit late here, but why is it called `mkDerivation`? I'd prefer `mkQtDerivation`, to make name distinguishable from stock `mkDerivation`
